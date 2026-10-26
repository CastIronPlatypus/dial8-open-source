<!--stratified-action
{
  "created": 1793047487,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-animationview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/AnimationView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-animationview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:9142",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0012",
  "version": 1
}
-->

A self-contained animation vocabulary: `AnimationType` selects one of eight presentational effects (icon carousel, typing, loading, success, failure, pulse, wave, bounce) and `AnimationConfiguration` supplies size, speed, colours and the icon/title pairs the carousel cycles through. Each private animation drives itself — a three-second `Timer` publisher for the carousel, a repeating `withAnimation` for loading/pulse/wave/bounce, a character timer for typing — so the component needs no external state. The `Wave` shape additionally exposes `animatableData` so its sine offset interpolates smoothly. Nothing in the shipped app instantiates `AnimationView` outside its own preview, so it is currently an unused effects library rather than part of a live surface.
