<!--stratified-action
{
  "created": 1793047508,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-settings-settingsdetailview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Views/Settings/SettingsDetailView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-settings-settingsdetailview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:3973",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0101",
  "version": 1
}
-->

Owns the `SettingsItem` model (identity plus a `SettingsItemType` of settings, voiceScribe, hotKeys, textReplacements or support) and its five static items, then routes the selected type to its content view: App Settings to [[impl-dial8-macos-views-settings-appsetupview-swift|flow]], Model Settings to [[impl-dial8-macos-views-whisper-whispermodelselectionview-swift|flow]], Hotkeys to [[impl-dial8-macos-views-settings-hotkeysview-swift|flow]], Text Replacements to [[impl-dial8-macos-views-settings-textreplacementsview-swift|flow]] and Support to [[impl-dial8-macos-views-settings-supportview-swift|flow]]. The pane is a plain scroll view over the current audio manager environment object, so adding a settings destination means adding a case here and an item to the list.
