<!--stratified-action
{
  "created": 1793047490,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-hud-hudmaincomponent-swift",
      "type": "serves"
    },
    {
      "dst": "r-hud-control",
      "reason": "recovered by ingest: this file is where the behaviour behind r-hud-control is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Components/HUD/HUDMainComponent.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-hud-hudmaincomponent-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:23249",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0025",
  "version": 1
}
-->

The HUD window and its root view. `HUDMainController` builds a borderless, transparent, non-activating `HUDWindow` (an `NSPanel`) at `statusBar` level that joins all spaces, sizes it from [[impl-dial8-macos-components-hud-hudlayout-swift|relates-to]], rasterises the hosting layer for cheap redraws, and parks it just above the Dock; `showAnimated`/`hideAnimated` post `HUDShouldAnimateIn`/`HUDShouldAnimateOut` so the SwiftUI fold-in is what the user sees, and a `RecordingLockedStateChanged` observer resizes the window between compact and expanded widths with an eased frame animation. The window overrides `makeKey` to a no-op (so dictation never steals focus from the target app) while `canBecomeKey` stays true for clicks, and it wires [[impl-dial8-macos-components-hud-hudeventhandler-swift|flow]] to the drag state and interaction state. `HUDMainView` composes the black pill, the grey outline, the multicolour Siri-style border and shadow that appear when [[impl-dial8-macos-services-audioservices-audiomanager-swift|flow]] reports detected speech, and embeds [[impl-dial8-macos-components-hud-hudstatusview-swift|flow]] for the live content; it also applies the fold/rotation/opacity fields from its own animation state and uses `drawingGroup()` to keep the animating gradients smooth.
