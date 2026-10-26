<!--stratified-action
{
  "capture_audit": {
    "at": 1793048689,
    "claims": 3,
    "note": "Re-read PLAN C11, sections 3-4: test target hosted by app, injectable UserDefaults, all five fixtures (v1-replacements.json 18 rules, v1-prefs.plist, legacy-shortcut.json, corrupt.json, testing-123.wav) already exist on disk; harness must host T1-T8 and I1-I4. Linked to per-model, legacy-migration and matching-unchanged requirements. Nothing dropped. C12 docs are done by the orchestrator, not a roadmap node.",
    "reqs": [
      "req-replacements-legacy-migration",
      "req-replacements-matching-unchanged",
      "req-replacements-per-model"
    ]
  },
  "created": 1793048650,
  "disposition": "now",
  "disposition_at": 1793048764,
  "edges": [
    {
      "dst": "req-replacements-legacy-migration",
      "reason": "the migration guarantee is only verifiable through these real-fixture tests",
      "type": "validated-by"
    },
    {
      "dst": "req-replacements-per-model",
      "reason": "T6 and I1-I3 that verify per-model application run in this harness",
      "type": "validated-by"
    },
    {
      "dst": "req-replacements-matching-unchanged",
      "reason": "T6 verifies identical output for unchanged rules",
      "type": "validated-by"
    },
    {
      "dst": "rm-model-columns-ui",
      "reason": "per-model checkbox settings depend on this capability",
      "type": "serves"
    },
    {
      "dst": "impl-dial8-macostests-target-config",
      "reason": "the test harness capability is realized by this piece of the new dial8 MacOSTests target",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macostests-fixtures-swift",
      "reason": "the test harness capability is realized by this piece of the new dial8 MacOSTests target",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macostests-textreplacementsmoketests-swift",
      "reason": "the test harness capability is realized by this piece of the new dial8 MacOSTests target",
      "type": "accomplished-by"
    }
  ],
  "horizon": "now",
  "in_progress": true,
  "in_progress_claim": {
    "agent": "msr-test-harness-fixed1",
    "at": 1793048764,
    "fingerprints": {}
  },
  "is_bead": false,
  "moscow": "must",
  "name": "rm-test-harness",
  "node_type": "capability",
  "priority": "1",
  "promoted_at": 1793048764,
  "source": "docs/model-specific-replacements/PLAN.md",
  "status": "drafting",
  "stratum": "capability",
  "uid": "n0157",
  "version": 1
}
-->

Add the XCTest target 'dial8 MacOSTests' hosted by the app, wire the real fixtures in 'dial8 MacOSTests/Fixtures' (Jeff's exported v1 rules and prefs, legacy-shortcut, corrupt, testing-123.wav), and make TextReplacementService accept an injected UserDefaults so tests use real suites. Plan C11; enables T1-T8 and I1-I4. Realized by the target wiring [[impl-dial8-macostests-target-config]], the shared fixture helper [[impl-dial8-macostests-fixtures-swift]] and the 18-rule smoke test [[impl-dial8-macostests-textreplacementsmoketests-swift]].
