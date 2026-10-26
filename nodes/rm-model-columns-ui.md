<!--stratified-action
{
  "capture_audit": {
    "at": 1793048690,
    "claims": 2,
    "note": "Re-read PLAN C9 and D2: single list, four checkbox columns with model headers, active model marked, editable regardless of active engine, edit sheet has the same toggles, new rules default to active model. Captured; verified manually by Jeff (I5).",
    "reqs": [
      "req-replacements-model-columns-ui",
      "req-replacements-per-model"
    ]
  },
  "created": 1793048651,
  "disposition": "scheduled",
  "disposition_at": 1793048692,
  "edges": [
    {
      "dst": "req-replacements-model-columns-ui",
      "reason": "this is the settings surface Jeff specified",
      "type": "validated-by"
    },
    {
      "dst": "req-replacements-per-model",
      "reason": "the checkboxes are how a rule's model set is edited",
      "type": "validated-by"
    },
    {
      "dst": "rm-test-harness",
      "reason": "per-model checkbox settings depend on this capability",
      "type": "accomplished-by"
    },
    {
      "dst": "rm-model-scoped-store",
      "reason": "per-model checkbox settings depend on this capability",
      "type": "accomplished-by"
    },
    {
      "dst": "rm-model-pinned-pipeline",
      "reason": "per-model checkbox settings depend on this capability",
      "type": "accomplished-by"
    }
  ],
  "horizon": "now",
  "is_bead": false,
  "moscow": "must",
  "name": "rm-model-columns-ui",
  "node_type": "surface",
  "priority": "4",
  "source": "docs/model-specific-replacements/PLAN.md",
  "status": "drafting",
  "stratum": "surface",
  "uid": "n0160",
  "version": 1
}
-->

Text Replacements settings: one list, each row with a checkbox column per model (headers Needle, Small, Large V3, Turbo; active model marked); every column editable regardless of active engine; edit sheet has the same four toggles, new rules default to the active model. Plan C9; verified by Jeff (I5).
