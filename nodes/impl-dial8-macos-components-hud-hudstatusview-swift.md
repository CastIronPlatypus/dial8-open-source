<!--stratified-action
{
  "created": 1793047490,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-hud-hudstatusview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/HUD/HUDStatusView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-hud-hudstatusview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:9667",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0026",
  "version": 1
}
-->

The HUD's content states. `AuthView` and `UsageView` are static sign-in and upgrade prompts (the latter uses the `StatusBarIcon` asset), kept for states the compact recording HUD no longer shows. `RecordingView` is the live one: while recording is locked it renders a red trash disc, the [[impl-dial8-macos-components-hud-audiowaveformview-swift|flow]] meter and an X that processes the take; while merely hovered it offers only discard; during audio setup or before capture it falls back to `SetupAnimationView`, whose eight bars march one step every 0.06 s. Every branch calls back into [[impl-dial8-macos-services-audioservices-audiomanager-swift|flow]] (`stopRecordingAndDiscardAudio`, `stopRecordingAndSendAudio`) rather than owning lifecycle. The file also defines `NativeToggleStyle`, a capsule toggle that imitates the macOS switch for settings rows.
