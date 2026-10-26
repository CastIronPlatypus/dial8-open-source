<!--stratified-action
{
  "created": 1793047491,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-visualeffectview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/VisualEffectView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-visualeffectview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:937",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0031",
  "version": 1
}
-->

A minimal `NSViewRepresentable` bridge to AppKit's blur: it builds an `NSVisualEffectView`, sets the caller's `material` and `blendingMode`, pins `state` to `.active` and forces `alphaValue` to 1 so the blur stays fully opaque, then re-applies those values on every SwiftUI update. On non-macOS platforms the whole type compiles away. It is the shared way the app gets translucent chrome, used for the titlebar strip in [[impl-dial8-macos-components-unifiedtoolbar-swift|flow]] and for backgrounds in the profile and sign-in surfaces.
