<!--stratified-action
{
  "created": 1793047510,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-settings-unifiedsettingsview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Views/Settings/UnifiedSettingsView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-settings-unifiedsettingsview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:13108",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0107",
  "version": 1
}
-->

The settings window the app actually opens: a `NavigationSplitView` whose sidebar lists Recent Activity, Model Settings, Hotkeys, Text Replacements, App Settings and Support (plus Developer under the DEVELOPMENT flag), each with an icon and colour, and whose detail pane swaps in the matching section. It owns the cross-section warning badges — a red exclamation on App Settings when permissions are missing and on Model Settings when no model is ready — and binds the live managers [[impl-dial8-macos-services-audioservices-audiomanager-swift]], [[impl-dial8-macos-services-hotkeymanager-swift]] and [[impl-dial8-macos-services-whispermanager-swift]]. Sections are composed from [[impl-dial8-macos-views-settings-transcriptionhistoryview-swift|flow]], [[impl-dial8-macos-views-whisper-whispermodelselectionview-swift|flow]], [[impl-dial8-macos-views-settings-hotkeysview-swift|flow]], [[impl-dial8-macos-views-settings-textreplacementsview-swift|flow]], [[impl-dial8-macos-views-settings-appsetupview-swift|flow]] and [[impl-dial8-macos-views-settings-supportview-swift|flow]].
