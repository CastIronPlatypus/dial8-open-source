<!--stratified-action
{
  "created": 1793047507,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-proupgradeoverlay-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Views/ProUpgradeOverlay.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-proupgradeoverlay-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:4673",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0095",
  "version": 1
}
-->

The celebration shown after a successful upgrade: a gradient "Welcome to Pro!" headline over a 100-piece confetti explosion, faded and scaled in on appear and auto-dismissed after eight seconds by flipping its `isPresented` binding back to false. `ConfettiView`, `ConfettiPiece` and the `ExplosionAnimation` modifier generate random angles, distances, rotations and delays purely from SwiftUI state, so the overlay needs no services. It is triggered from the upgrade flow in [[impl-dial8-macos-views-settings-subscriptionbuttonsview-swift|flow]] once a checkout completes.
