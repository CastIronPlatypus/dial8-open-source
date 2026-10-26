<!--stratified-action
{
  "created": 1793047997,
  "edges": [
    {
      "dst": "impl-dial8-macos-services-hotkeymanager-swift",
      "reason": "recovered by ingest: HotkeyManager.swift is one of the files that implements hotkey-input",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-globalhotkeymanager-swift",
      "reason": "recovered by ingest: GlobalHotkeyManager.swift is one of the files that implements hotkey-input",
      "type": "accomplished-by"
    },
    {
      "dst": "dictation-capture",
      "reason": "reciprocal of dictation-capture accomplished-by hotkey-input",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "hotkey-input",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "impl",
  "status": "drafting",
  "stratum": "components",
  "uid": "n0117",
  "version": 1
}
-->

The global input layer: an event tap that watches modifier flags and key codes, debounces the Fn key, maps a pressed combination to a configured action, and owns the recording state machine (hidden / overlay / transcribing) that the HUD mirrors.


What answers that responsibility is the component set below: [[impl-dial8-macos-services-globalhotkeymanager-swift]] and [[impl-dial8-macos-services-hotkeymanager-swift]] — each carries one part of it, and none of them exists for its own sake.
