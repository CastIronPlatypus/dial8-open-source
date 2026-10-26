<!--stratified-action
{
  "created": 1793047493,
  "edges": [
    {
      "dst": "data-models",
      "reason": "reciprocal of data-models accomplished-by impl-dial8-macos-models-hotkeyconfiguration-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Models/HotkeyConfiguration.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-models-hotkeyconfiguration-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:5657",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0039",
  "version": 1
}
-->

The hotkey data model shared by configuration, persistence and detection. `HotkeyConfiguration` pairs a `HotkeyAction` (`pushToTalk`, `toggleMode`, and the deprecated `transcribe` that now degrades to toggle) with a `KeyCombo` of modifier bits and key codes, all `Codable` so [[impl-dial8-macos-services-hotkeymanager-swift]] can round-trip the array through UserDefaults. `KeyCodeMap` renders Carbon key codes as labels (Fn is 63 or 179), and the modifier predicates read `CGEventFlags` bits directly — the same encoding [[impl-dial8-macos-services-globalhotkeymanager-swift]] compares against in its event tap, which is why display and detection can never disagree.
