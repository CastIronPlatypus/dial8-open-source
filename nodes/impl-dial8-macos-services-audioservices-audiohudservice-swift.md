<!--stratified-action
{
  "created": 1793047495,
  "edges": [
    {
      "dst": "audio-capture",
      "reason": "reciprocal of audio-capture accomplished-by impl-dial8-macos-services-audioservices-audiohudservice-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AudioServices/AudioHUDService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-audioservices-audiohudservice-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:4193",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0045",
  "version": 1
}
-->

`AudioHUDService` owns the recording chrome: `showHUD` lazily creates a [[impl-dial8-macos-components-hud-hudmaincomponent-swift|flow]] `HUDMainController` wired to the [[impl-dial8-macos-services-audioservices-audiomanager-swift]] and shows it animated, while `hideHUD` defers teardown by 0.1 s behind an `isHUDCleanupInProgress` guard so rapid start/stop cycles cannot release a controller mid-animation. `showDeviceChangeNotification` replaces any existing [[impl-dial8-macos-components-hud-devicenamewindowcontroller-swift]] anchored above the HUD window. All window work is marshalled to the main queue and `cleanup()` closes both windows; the one state worth watching is a cleanup flag stuck true, which would swallow every later `hideHUD`.
