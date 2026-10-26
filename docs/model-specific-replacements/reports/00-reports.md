# Research reports: model-specific text replacements

Six independent subagents each read the code and answered one question, on 2026-10-26. Below is each agent's report, condensed to its recommendations. Line numbers refer to `main` at afc6e5c.

## 1. How would a senior developer approach this?

- Define one model identity next to `TranscriptionEngineKind`: `TranscriptionModelID { engine, variant? }`, with `current` and `allKnown`. `allKnown` comes from the same list that `WhisperManager` uses. When `current` is nil (the selected Whisper model was deleted, so `selectedModelSize == ""`), log it and apply nothing.
- Add `model` to `TextReplacement` and decode it with `decodeIfPresent` in the existing custom `init(from:)`, the same way the legacy `shortcut` field is handled. Migrate once, record a schema version, and back up the raw blob to `textReplacements.v1.backup` first.
- Options for legacy rules, recommended (b):
  - (a) assign them to the active model;
  - (b) copy them into every known model, which keeps today's behavior exactly;
  - (c) put them in an unassigned group that doesn't apply.
- Fix the silent data-loss path: `loadReplacements()` swallows a decode error with `try?` and replaces the user's list with 4 defaults.
- Replace `applyReplacements(to:)` with `applyReplacements(to:for:)` and delete the old signature, so the compiler flags all 7 call sites in `TranscriptionResultHandler.swift` (lines 66, 73, 89, 113, 120, 136, 177).
- Pin the model when transcription starts (in the router) and carry it with the result, so switching models mid-dictation doesn't apply the wrong rules. `needleKeywords()` should use only the Needle group.
- UI: one `Section` per model, including empty groups and models that aren't installed. Badge the active one. Add a model picker in the edit sheet and a "Copy to…" action.
- Tests: v1 fixture migration, a corrupt blob isn't overwritten, filtering by model, Needle keywords come only from the Needle group, model pinning.

## 2. What is the right way?

- Same `TranscriptionModelID`, encoded as a stable string (`whisper/largev3turbo`, `needle`). Never key on display names.
- `model` on each rule, `decodeIfPresent`, a one-time migration, and a `schemaVersion`. Recommended (a): legacy rules go to the active model, with a one-time notice.
- Decode the array one element at a time, so one bad rule doesn't wipe the rest. Seed defaults only when the key is truly absent. On failure, back up the raw data and show the error.
- Service API: `replacements(for:)`, `applyReplacements(to:model:)` and `groupedByModel`. Remove the variant with no model argument.
- The router captures the model once and returns it with the text (`TranscriptionOutput`). The result handler applies that model's rules.
- UI: sections for every known model, an Active badge, a picker in the sheet, and Copy/Move actions. Models that no longer exist go in an "Unavailable model" group and are never dropped.
- Avoid: a separate defaults key per model, filtering in the view, keying on display strings, and any migration that can overwrite data.

## 3. What would a top developer add, unasked?

1. Carry the producing model in the `Result` rather than re-reading the selection.
2. Merge the 7 apply call sites into one `TranscriptPostProcessor.process(text:model:)`.
3. A versioned migration with a backup. Its legacy default is a `.global` "All models" group, which loses nothing.
4. A typed model registry. Orphaned groups stay visible.
5. Copy/Move to model, multi-select, and the active badge.
6. Make Needle keyword biasing model-aware.
7. Fix matching (owner approval needed). The current case-insensitive substring replacement matches inside other words and chains rules; use whole-word `NSRegularExpression` with the longest trigger first, in one pass.
8. Tests: an XCTest target (none exists), an injectable `UserDefaults(suiteName:)` instead of hard-coded `.standard`, golden-file migration tests, table-driven filtering tests, and an encode/decode round-trip.
9. `os.Logger` with category `com.dial8.replacements`, logging the model ID and the IDs of the rules that fired.
10. Import/export of rule sets with `fileExporter`/`fileImporter`.

## 4. What is the most elegant way?

- One `modelID: String` field. `TranscriptionEngineKind.activeModelID` is `"whisper/<SelectedWhisperModel>"` or `"needle"`. `allModelIDs` and `displayName(for:)` drive the section headers.
- Legacy rules default to a real group (the model active on the first launch after the upgrade), saved once. No optional and no "nil = all", because that adds a global concept nobody asked for.
- The service owns filtering: `replacements(for:)`, `activeReplacements`, `grouped`. `applyReplacements` and `needleKeywords()` both use `activeReplacements`.
- Keep one flat array under `textReplacements`.
- This agent also claimed `applyReplacements` has no callers. That is wrong: there are 7 call sites in `TranscriptionResultHandler.swift`.

## 5. What is the most robust way?

- `TranscriptionModelID { engine, model }` with key `"whisper:largev3turbo"` / `"needle:default"`. Persist the key, not an index.
- `modelKey` decoded with `decodeIfPresent`. A one-time migration tags untagged rules with the active key, logs the count, sets `schemaVersion = 2` and saves a backup.
- A corrupt list is logged and left untouched, never overwritten. Seed only when the key is missing.
- `applyReplacements(to:for:)` with a required model and no default, plus `move(_:to:)` and `copy(_:to:)`.
- The router captures the model and returns `(text, model)`. `needleKeywords()` uses the Needle group only.
- UI: sections for `TranscriptionModelID.all`. Unknown tags go in an "Unknown model" section that stays editable.
- One tagged array, rather than a list or dictionary per model.

## 6. Greatest harmony with practicality

- Reuse what exists: the custom decoder, `TranscriptionEngineKind.current`, `SelectedWhisperModel`, and the fact that every consumer goes through the service.
- `ReplacementScope { engine, model? }`, where `model == nil` means any model of that engine. `scope: ReplacementScope?` on the rule. Read `active` from UserDefaults, so the service doesn't depend on `WhisperManager`.
- Legacy `nil` means it applies to every model, which keeps today's behavior. These rules show in an "Unassigned" group with "Move to model…". Confirm with the owner.
- Filter inside the service, so the 7 call sites don't change. `needleKeywords()` gets a one-line change.
- Group in the view with `Dictionary(grouping:)`. Active first, then alphabetical, then Unassigned.
- Do now: a flat array and an open-string model ID. Later: many-to-many scopes, schema versions.
- Fix the `try?` data-loss path. Move `"SelectedWhisperModel"` into a constant (it's written in 3 places).
