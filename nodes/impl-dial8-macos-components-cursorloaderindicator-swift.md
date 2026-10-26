<!--stratified-action
{
  "created": 1793047488,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-cursorloaderindicator-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/CursorLoaderIndicator.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-cursorloaderindicator-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:1879",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0015",
  "version": 1
}
-->

A tiny floating "working…" indicator: `CursorLoaderIndicatorWindowController` builds a 40×24 borderless window centred just above the supplied cursor point, at `floating + 2` level with `ignoresMouseEvents`, no shadow, and `canJoinAllSpaces`/`stationary` collection behaviour so it never steals focus. It hosts `LoadingDotsView`, a SwiftUI view whose 0.25 s timer cycles one to three dots, and exposes only `show()`/`hide()` as `orderFront`/`orderOut`. The controller is created and torn down by [[impl-dial8-macos-services-audioservices-audiomanager-swift|flow]] while transcription is running, which is why it is deliberately click-through and screen-positioned rather than window-relative.
