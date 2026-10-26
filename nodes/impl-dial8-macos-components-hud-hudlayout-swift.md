<!--stratified-action
{
  "created": 1793047490,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-hud-hudlayout-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/HUD/HUDLayout.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-hud-hudlayout-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:2461",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0024",
  "version": 1
}
-->

The single source of HUD geometry and styling: a 68×32 pill with 16-point corners that widens to 120 when recording is locked, horizontal/vertical padding and spacing, a 34-point icon column, the `buttonArea` rectangle used for hit-testing, button insets, and the three text styles plus three animation timings every HUD view shares. Colours are semantic wrappers over `NSColor` rather than fixed values, so light and dark mode come for free. It also carries the selected-text overlay's 428-point width and padding. Because it is nothing but constants and small factories, every other HUD file — window, event handler, status view, control buttons — reads from it instead of inventing its own numbers.
