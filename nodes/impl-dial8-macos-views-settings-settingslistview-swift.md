<!--stratified-action
{
  "created": 1793047509,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-settings-settingslistview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Views/Settings/SettingsListView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-settings-settingslistview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:4894",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0102",
  "version": 1
}
-->

The legacy settings sidebar: a selection-bound `List` over `SettingsItem.defaultItems` (defined in [[impl-dial8-macos-views-settings-settingsdetailview-swift]]) that selects Model Settings on first appear and renders each row through `SettingsRowView`. Each row can show a red warning triangle, decided by re-checking microphone, accessibility and speech-recognition permission state through [[impl-dial8-macos-services-permissionmanager-swift|flow]] whenever the view appears. It is the counterpart to the split view in [[impl-dial8-macos-views-settings-unifiedsettingsview-swift|flow]] and pairs with the detail pane for the selected item.
