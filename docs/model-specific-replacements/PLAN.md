# Model-specific text replacements: unified implementation plan

Written 2026-10-26 from the six research reports in `reports/00-reports.md` and from the graphify code graph (`graphify-out/`). Jeff's decisions are recorded in section 0. Execution happens through the stratified-action roadmap (CHANGE mode on the existing `.stratified-action` graph), with one subagent per roadmap portion.

## 0. Decisions (Jeff, 2026-10-26)

- **D1. Granularity is per model.** There are four models: Needle, Whisper Small, Whisper Large V3 and Whisper Large V3 Turbo.
- **D2. The UI is one list, with a checkbox column for each model**, not a list grouped by model. A single rule can be enabled for any combination of models. Every column can be edited no matter which engine or model is active.
- **D3. At runtime, only rules checked for the active model are applied.**
- **D4. Existing rules (which have no model) migrate as checked for Whisper Large V3 Turbo and Whisper Large V3.**
- **D5. Matching behavior is not changed.** It is still a case-insensitive substring replace, applied in sequence. Fixing that is separate work.
- Inherited from earlier: fail loud, no silent fallbacks (CLAUDE.md rules 1 and 14).

## 1. Changes (indexed)

| ID | Change |
| --- | --- |
| C1 | Add a `TranscriptionModelID` value type with stable string keys `needle`, `whisper/Small`, `whisper/largev3` and `whisper/largev3turbo`. It provides `current` (the active model, or nil when Whisper has no selected size), `all` (in display order) and `displayName`. Move `"SelectedWhisperModel"` into one constant. |
| C2 | Add `models: Set<String>` (model keys) to `TextReplacement`. Decode it with `decodeIfPresent`. When it is missing, treat the rule as legacy (see C3). Encode it always. |
| C3 | One-time migration in `loadReplacements()`. Copy the raw blob to `textReplacements.v1.backup`. Set every legacy rule's `models` to `{whisper/largev3turbo, whisper/largev3}` (D4). Save, set `textReplacementsSchemaVersion = 2`, and log the count. |
| C4 | Fail loud on load. Seed the default rules only when the `textReplacements` key is absent. If data exists but doesn't decode, log the error, keep the bytes untouched (copy them to `textReplacements.corrupt`), and never overwrite them. Surface the problem through `TranscriptionErrorPresenter`. |
| C5 | Service API: `replacements(for: TranscriptionModelID)`, `applyReplacements(to:for:)` (the model argument is required, and the old signature is removed), and `setModel(_:enabled:for:)` to toggle one checkbox. |
| C6 | Pin the model at transcription start. `TranscriptionEngineRouter.transcribe` captures `TranscriptionModelID.current` alongside `engine` and returns it with the text. If it is nil, the router fails loud: "no Whisper model selected". |
| C7 | Carry the pinned model through to the 7 `applyReplacements` call sites in `TranscriptionResultHandler`, including when accumulated block-mode text is flushed. |
| C8 | `needleKeywords()` reads only the rules checked for `needle`. |
| C9 | UI: in `TextReplacementsView`, each rule row gets 4 checkboxes in columns with model headers, and the active model's header is marked. `ReplacementEditSheet` gets the same 4 toggles; new rules default to the active model. |
| C10 | Logging: the router's `🎧 Transcription` line includes the model key. `applyReplacements` logs the model key and which rules fired. |
| C11 | Add a test target `dial8 MacOSTests` (XCTest, hosted by the app) with fixtures. The service accepts an injected `UserDefaults` so tests can use a real `UserDefaults(suiteName:)` suite. |
| C12 | Docs: update the vault note `Infrastructure/Computers/Shadowgoose/Setups/textreplacements.md` with a model column, and add a short section on the feature to `docs/cactus-needle-implementation.md`. |

## 2. Code map (from graphify, indexed to changes)

| ID | Symbol | Location | Changes |
| --- | --- | --- | --- |
| S1 | `TextReplacement` (struct, `CodingKeys`, `init(from:)`, `encode(to:)`, 3 inits) | `dial8 MacOS/Services/TextReplacementService.swift` L4–60 | C2 |
| S2 | `TextReplacementService` (`shared`, `replacements`, `isEnabled`, `init`) | same file L62–76 | C4, C5, C11 |
| S3 | `TextReplacementService.applyReplacements(to:)` | same file L78 | C5, C10 |
| S4 | `addReplacement` / `removeReplacement` / `updateReplacement` / `setEnabled` / `saveReplacements` | same file L100–130 | C5 |
| S5 | `TextReplacementService.loadReplacements()` | same file L131 | C3, C4 |
| S6 | `TranscriptionEngineKind` (`current`, `displayName`, keys) | `dial8 MacOS/Services/Transcription/TranscriptionEngine.swift` L5 | C1 |
| S7 | `TranscriptionEngineRouter.transcribe` / `route` | same file L48, L111 | C6, C10 |
| S8 | `TranscriptionEngineRouter.needleKeywords()` | same file, around L139 | C8 |
| S9 | `WhisperManager.selectedModelSize`, `"SelectedWhisperModel"` writes (L186, L246, L287, L302), `modelDisplayInfo` | `dial8 MacOS/Services/WhisperManager.swift` | C1 |
| S10 | `TranscriptionResultHandler` — `cleanAndInsertText` L52, `cleanAndInsertAccumulatedText` L96, `handleTranscriptionResult` L149, `insertAccumulatedText` L187; `applyReplacements` calls at L66, 73, 89, 113, 120, 136, 177 | `dial8 MacOS/Services/TextInteractionService/TranscriptionResultHandler.swift` | C7 |
| S11 | Callers of `handleTranscriptionResult`: `AudioTranscriptionService.handleTranscriptionResult`, `AudioProcessingQueueService.processWithSelectedEngine`, `AudioSegmentationService.handleAccumulatedText` | `dial8 MacOS/Services/AudioServices/*.swift` | C6, C7 |
| S12 | `TextReplacementsView`, `ReplacementRow` (L116), `ReplacementEditSheet` (L210) | `dial8 MacOS/Views/Settings/TextReplacementsView.swift` | C9 |
| S13 | `TranscriptionErrorPresenter.present` | `dial8 MacOS/Services/Transcription/TranscriptionErrorPresenter.swift` | C4, C6 |
| S14 | `dial8.xcodeproj/project.pbxproj` (new test target) | project file | C11 |

File boundaries: model identity lives in `TranscriptionEngine.swift`. Storage, migration and filtering live in `TextReplacementService.swift`, and nothing else filters. The UI only renders and toggles. The router pins the model, and the handler only forwards it.

## 3. TDD tests (unit; nothing mocked)

Every test uses a real `UserDefaults(suiteName: "dial8.tests.<UUID>")` and removes it in `tearDown`. Fixtures are real files in `dial8 MacOSTests/Fixtures/`.

| ID | Test | Covers |
| --- | --- | --- |
| T1 | `TranscriptionModelID` keys round-trip through their strings. `all` is in display order. `current` reads the real defaults keys for each engine and size, and is nil when the size is `""`. | C1 |
| T2 | Decode `v1-replacements.json` (Jeff's real 18 rules, exported from `com.liam.dial8` before the Claude rule was added). Every rule decodes with `models == nil`, so it is legacy. | C2 |
| T3 | After migration, all 18 rules have models `{whisper/largev3turbo, whisper/largev3}`, the backup key holds the original bytes exactly, the schema version is 2, and running the migration a second time changes nothing. | C3 |
| T4 | Legacy `shortcut` format (`legacy-shortcut.json`) still migrates to `triggerTexts` and then to models. | C2, C3 |
| T5 | Corrupt data (`corrupt.json`, truncated) is left untouched and copied to `.corrupt`, and the defaults are not seeded. When the key is absent, the defaults are seeded. | C4 |
| T6 | `applyReplacements(to:for:)` applies only the rules checked for that model. One rule checked for two models applies under either one and under neither of the others. | C5 |
| T7 | `setModel(_:enabled:for:)` persists. After reloading from the same suite, the checkbox state is unchanged. | C5 |
| T8 | `needleKeywords` returns only the replacement values of rules checked for `needle`. | C8 |

## 4. Integration tests (real engine, real audio; nothing mocked)

| ID | Test | Assets |
| --- | --- | --- |
| I1 | Real Needle run: route `testing-123.wav` through `TranscriptionEngineRouter` with the engine set to `needle`. The returned model is `needle`. A rule `testing → TESTED` checked only for `needle` fires. The same rule checked only for `whisper/Small` does not fire. | `dial8 MacOSTests/Fixtures/testing-123.wav`: Jeff's real 5.2 s recording "Testing, testing 123. This is a test for UND." (captured 2026-10-26, header repaired) |
| I2 | Model pinning: start a Needle transcription, change `transcriptionEngine` to `whisper` before it completes, and check that the replacements applied are the `needle` set. | same WAV |
| I3 | End-to-end through `TranscriptionResultHandler` in block mode: the accumulated and flushed text has the pinned model's rules applied. Check the text the handler produces before insertion; no keystrokes are sent. | same WAV |
| I4 | Real-defaults migration: copy Jeff's exported `com.liam.dial8` plist (`v1-prefs.plist`) into a test suite, run the service init, and check that all 18 rules migrate as specified in D4, with the backup present. | `dial8 MacOSTests/Fixtures/v1-prefs.plist` |
| I5 | Manual, by Jeff: build, install, dictate with Needle and then with Whisper Turbo, and confirm only the checked rules fire. Check the columns in Settings. | — |

Assets are created in the first roadmap portion (fixtures plus the test target). Without the test target, no other portion can test anything.

## 5. Execution

Roadmap through stratified-action CHANGE mode on the existing graph. Portions run as subagents in their own worktrees, each driving its portion to completion with the stratified-action skill, then they are merged into `main`. The integration tests (I1–I4) run last.
