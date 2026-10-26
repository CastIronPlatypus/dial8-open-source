<!--stratified-action
{
  "capture_audit": {
    "at": 1793048690,
    "claims": 3,
    "note": "Re-read PLAN C1-C5, C8 and D1, D3-D5: model keys and display names, SelectedWhisperModel constant, models set decoded with decodeIfPresent, migration to {largev3turbo, largev3} with v1 backup and schemaVersion 2 idempotent, fail-loud load (seed only when absent, corrupt bytes copied to .corrupt and surfaced), required model parameter on applyReplacements with old signature removed, setModel persistence, needleKeywords needle-only, matching unchanged. All captured; tests T1-T8.",
    "reqs": [
      "req-replacements-legacy-migration",
      "req-replacements-matching-unchanged",
      "req-replacements-per-model"
    ]
  },
  "created": 1793048651,
  "disposition": "now",
  "disposition_at": 1793049102,
  "edges": [
    {
      "dst": "req-replacements-per-model",
      "reason": "this is where each rule records which models it applies to and where filtering happens",
      "type": "validated-by"
    },
    {
      "dst": "req-replacements-legacy-migration",
      "reason": "the migration and fail-loud load live in this store (PLAN C3, C4)",
      "type": "validated-by"
    },
    {
      "dst": "req-replacements-matching-unchanged",
      "reason": "applyReplacements(to:for:) must filter by model without changing matching (PLAN D5)",
      "type": "validated-by"
    },
    {
      "dst": "rm-model-columns-ui",
      "reason": "per-model checkbox settings depend on this capability",
      "type": "serves"
    },
    {
      "dst": "impl-dial8-macostests-modelscopedstoretests-swift",
      "reason": "PLAN C1-C5/C8 change realized in this file",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-transcription-transcriptionengine-swift",
      "reason": "PLAN C1-C5/C8 change realized in this file",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-whispermanager-swift",
      "reason": "PLAN C1-C5/C8 change realized in this file",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-textreplacementservice-swift",
      "reason": "PLAN C1-C5/C8 change realized in this file",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-textinteractionservice-transcriptionres",
      "reason": "PLAN C1-C5/C8 change realized in this file",
      "type": "accomplished-by"
    }
  ],
  "horizon": "now",
  "in_progress": true,
  "in_progress_claim": {
    "agent": "msr-model-store-93886",
    "at": 1793049102,
    "fingerprints": {}
  },
  "is_bead": false,
  "moscow": "must",
  "name": "rm-model-scoped-store",
  "node_type": "capability",
  "priority": "2",
  "promoted_at": 1793049102,
  "source": "docs/model-specific-replacements/PLAN.md",
  "status": "drafting",
  "stratum": "capability",
  "uid": "n0158",
  "version": 1
}
-->

Model identity and per-model storage: TranscriptionModelID with stable keys (needle, whisper/Small, whisper/largev3, whisper/largev3turbo); TextReplacement.models set; one-time migration of legacy rules to {largev3turbo, largev3} with a v1 backup; fail-loud load that never overwrites corrupt data; service API replacements(for:), applyReplacements(to:for:), setModel(_:enabled:for:); needleKeywords limited to needle rules. Plan C1-C5, C8; tests T1-T8.
