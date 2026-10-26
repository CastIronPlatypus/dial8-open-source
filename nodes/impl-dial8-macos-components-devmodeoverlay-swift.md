<!--stratified-action
{
  "created": 1793047488,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-devmodeoverlay-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/DevModeOverlay.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-devmodeoverlay-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:944",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0016",
  "version": 1
}
-->

A `DEVELOPMENT`-only SwiftUI overlay exposing two `@AppStorage` switches: `devModeEnabled` and, once that is on, `showOnboardingInDevMode`. With `showControls` it renders a yellow translucent panel of toggles; without it, it shows a small "Dev Mode On" badge or nothing at all. Because the flags live in `UserDefaults`, flipping them persists across launches and changes which startup path the app takes. It is mounted as a top-trailing overlay on the main window in [[impl-dial8-macos-application-dial8app-swift|flow]].
