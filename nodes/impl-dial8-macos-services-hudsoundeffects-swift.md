<!--stratified-action
{
  "created": 1793047498,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-services-hudsoundeffects-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/HUDSoundEffects.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-hudsoundeffects-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:3444",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0062",
  "version": 1
}
-->

Four `NSSound` cues (open, ready, close, processing) chosen from the system sound library and stored by name in `UserDefaults`, each property's `didSet` re-running `setupSounds` so a settings change takes effect immediately.

Play methods are guarded by a single `soundsEnabled` flag and volumes are hard-coded (0.3, with a quieter 0.2 for processing), so the audio identity of the HUD is a fixed choice rather than a user-mixed one. The cues are fired from the recording lifecycle driven by [[impl-dial8-macos-services-audioservices-audiomanager-swift|flow]] and [[impl-dial8-macos-components-hud-hudmaincomponent-swift|flow]]; `loadCustomSound` is a bundle-lookup helper with no callers today.
