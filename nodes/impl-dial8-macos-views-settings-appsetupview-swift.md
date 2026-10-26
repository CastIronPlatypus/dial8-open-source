<!--stratified-action
{
  "created": 1793047508,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-settings-appsetupview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Views/Settings/AppSetupView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-settings-appsetupview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:8136",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0098",
  "version": 1
}
-->

The App Settings pane: three permission rows (microphone, accessibility, speech detection) that render as a green check when granted and as a red "Give Access" action otherwise, each routed through [[impl-dial8-macos-services-permissionmanager-swift|flow]] and the system settings deep links. Below them it exposes `launchAtLogin` through `SMAppService`, a transcription-cleaning toggle, and HUD sound-effect preferences read from and written back to [[impl-dial8-macos-services-hudsoundeffects-swift]]. Status lines and buttons come from the shared primitives in [[impl-dial8-macos-views-settings-commonviews-swift]].
