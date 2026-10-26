<!--stratified-action
{
  "created": 1793047509,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-settings-textreplacementsview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Views/Settings/TextReplacementsView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-settings-textreplacementsview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:19277",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0105",
  "version": 1
}
-->

Manages the replacement dictionary: an enable switch bound to [[impl-dial8-macos-services-textreplacementservice-swift|flow]].isEnabled, an "Add Replacement" button opening a sheet, and a list of existing rows with edit and delete affordances, plus an empty state when nothing is defined. All writes go straight through the service (which persists to UserDefaults), so this view holds only sheet/selection state. The entries it edits are what the pipeline in [[impl-dial8-macos-services-textinteractionservice-transcriptionres|flow]] applies after cleaning and before insertion.
