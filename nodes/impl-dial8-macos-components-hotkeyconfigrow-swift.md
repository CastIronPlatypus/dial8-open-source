<!--stratified-action
{
  "created": 1793047491,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-hotkeyconfigrow-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/HotkeyConfigRow.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-hotkeyconfigrow-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:4640",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0028",
  "version": 1
}
-->

One settings row per [[impl-dial8-macos-models-hotkeyconfiguration-swift|relates-to]] value: the action name on the left, the current chord rendered as individual `Command`/`Shift`/`Control`/`Option`/`Fn` plus key-code chips (or `Unassigned` for the empty combo), an edit button, and a Reset button. While `isLearning` is true the chips collapse into an italic "Record Shortcut" prompt; the row mirrors `HotkeyManager.currentLearningConfig` and starts learning through [[impl-dial8-macos-services-hotkeymanager-swift|flow]], which owns capture and persistence. Reset delegates to `resetToDefaults()`, so the row holds no persistence of its own. It is rendered from the settings Hotkeys pane.
