<!--stratified-action
{
  "created": 1793047499,
  "edges": [
    {
      "dst": "hotkey-input",
      "reason": "reciprocal of hotkey-input accomplished-by impl-dial8-macos-services-hotkeymanager-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/HotkeyManager.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-hotkeymanager-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:8616",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0063",
  "version": 1
}
-->

Persistence and matching layer for user-configured shortcuts: it decodes `[HotkeyConfiguration]` from `UserDefaults` (with a version stamp so a shipped default change resets stale configs) and answers the lookup that the global event tap needs.

`findConfigurationForKeyCombo(modifiers:keyCode:)` masks out irrelevant `CGEventFlags` and compares modifier-only combos (`keyCode == -1`) or full key combos, returning the matching [[impl-dial8-macos-models-hotkeyconfiguration-swift|flow]]; [[impl-dial8-macos-services-globalhotkeymanager-swift|flow]] calls it on every flagsChanged event. `startLearning(for:)` performs the rebind capture, and `resetToDefaults` restores a single Option-key push-to-talk entry. Edits come from [[impl-dial8-macos-components-hotkeyconfigrow-swift|flow]] in the settings surface, and every mutation re-encodes the whole array back to `UserDefaults`.
