<!--stratified-action
{
  "created": 1793047489,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-hud-devicenamewindowcontroller-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/HUD/DeviceNameWindowController.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-hud-devicenamewindowcontroller-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:5366",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0018",
  "version": 1
}
-->

A transient "microphone changed" toast: `DeviceNameWindowController` builds a 320×68 non-activating, borderless `NSPanel` at `floating + 1`, clear background, `canJoinAllSpaces`/`stationary`/`ignoresCycle`/`fullScreenAuxiliary`, and positions it 10 points above the parent window (or at screen centre-upper when there is none). It fades in over 0.2 s via `NSAnimationContext`, auto-hides after three seconds with the same animation and then closes itself, so it never needs dismissal input. `DeviceNameView` picks an emoji from the device name (AirPods/headphones, MacBook/built-in, USB microphone, display, default speaker) and shows "Microphone changed / Using <name>" in a rounded black card matching the HUD corner radius. It is instantiated by the audio HUD service when the input device changes.
