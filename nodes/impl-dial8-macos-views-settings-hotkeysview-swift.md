<!--stratified-action
{
  "created": 1793047508,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-settings-hotkeysview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Views/Settings/HotKeysView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-settings-hotkeysview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:3565",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0100",
  "version": 1
}
-->

The hotkey settings section: it looks up the push-to-talk configuration in [[impl-dial8-macos-services-hotkeymanager-swift|flow]].hotkeyConfigurations and shows it in a [[impl-dial8-macos-components-hotkeyconfigrow-swift|flow]] so the user can re-record or reset the combination, with the "hold to record, release to process" framing and the reminder that pressing Space while recording locks hands-free mode. A divider and a short recording-controls legend follow, and if no push-to-talk configuration exists the section renders nothing at all — the row is the only interactive affordance.
