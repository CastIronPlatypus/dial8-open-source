<!--stratified-action
{
  "bound_at": "0.15.0",
  "created": 1793049421,
  "edges": [
    {
      "dst": "req-replacements-per-model",
      "reason": "T1, T6, T7 and T8 prove rules are stored and applied per model",
      "type": "validated-by"
    },
    {
      "dst": "req-replacements-legacy-migration",
      "reason": "T2-T5 prove legacy rules migrate to the D4 set with a backup and corrupt data is never overwritten",
      "type": "validated-by"
    },
    {
      "dst": "req-replacements-matching-unchanged",
      "reason": "T6 proves matching under a checked model is the same case-insensitive substring replace",
      "type": "validated-by"
    },
    {
      "dst": "rm-model-scoped-store",
      "reason": "reciprocal of rm-model-scoped-store accomplished-by impl-dial8-macostests-modelscopedstoretests-swift",
      "type": "serves"
    }
  ],
  "impl_path": "/data/projects/CastIronPlatypus/dial8-msr-p2/dial8 MacOSTests/ModelScopedStoreTests.swift",
  "is_bead": true,
  "name": "impl-dial8-macostests-modelscopedstoretests-swift",
  "node_type": "impl",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0164",
  "version": 1
}
-->

Unit tests T1–T8 for the model-scoped store, each against a fresh real `UserDefaults(suiteName:)` suite from [[impl-dial8-macostests-fixtures-swift]] and the real fixture files, with nothing mocked. They check that `TranscriptionModelID` keys round-trip, list in display order and resolve the active model from the settings in [[impl-dial8-macos-services-transcription-transcriptionengine-swift]]; that Jeff's 18 real v1 rules decode as legacy, migrate once to Whisper Large V3 Turbo and Whisper Large V3 with the raw bytes backed up, and stay unchanged on a second load; that the legacy `shortcut` shape migrates too; that corrupt data is kept, copied aside and never overwritten while an absent key seeds defaults; that rules apply only under their checked models; that `setModel` persists across a reload; and that the Needle keyword list uses only rules checked for `needle`, all in [[impl-dial8-macos-services-textreplacementservice-swift]]. Part of [[rm-model-scoped-store]].
