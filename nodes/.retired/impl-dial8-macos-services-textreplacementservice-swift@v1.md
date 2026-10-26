<!--stratified-action
{
  "created": 1793047502,
  "edges": [
    {
      "dst": "app-support",
      "reason": "reciprocal of app-support accomplished-by impl-dial8-macos-services-textreplacementservice-swift",
      "type": "serves"
    },
    {
      "dst": "r-text-polish",
      "reason": "recovered by ingest: this file is where the behaviour behind r-text-polish is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Services/TextReplacementService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-textreplacementservice-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:5714",
  "retire_reason": "C11: init now takes an injected UserDefaults (default .standard) so tests can use real suites; shared unchanged",
  "retired_at": 1793048891,
  "status": "retired",
  "stratum": "implementation",
  "uid": "n0077",
  "version": 1
}
-->

User-authored find-and-replace rules applied to every transcript before insertion: `applyReplacements(to:)` short-circuits when the feature is off or the list is empty, otherwise runs each enabled rule's trigger texts through case-insensitive `replacingOccurrences` in array order.

Order therefore matters — a later rule can rewrite an earlier rule's output — and matching is plain substring, so short triggers like "PM" hit inside unrelated words. Rules are `TextReplacement` values persisted as JSON in `UserDefaults` under `textReplacements` plus a separate `textReplacementsEnabled` flag, and the decoder migrates a legacy single-`shortcut` shape into `triggerTexts`. Callers are [[impl-dial8-macos-services-textinteractionservice-transcriptionres|flow]] before insertion, with editing in [[impl-dial8-macos-views-settings-textreplacementsview-swift]].
