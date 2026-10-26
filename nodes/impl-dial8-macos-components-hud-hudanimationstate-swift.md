<!--stratified-action
{
  "created": 1793047489,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-hud-hudanimationstate-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/HUD/HUDAnimationState.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-hud-hudanimationstate-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:5445",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0020",
  "version": 1
}
-->

The observable state behind every HUD animation: glow intensity, wave phase, breathe scale, two ring rotations, drawer offset, and the fold fields (`foldProgress`, `scaleY`, `opacity`, `rotationAngle`, `perspectiveAmount`) that drive the book-like open/close. `animateIn` starts folded edge-on and springs open at stiffness 280/damping 25, while `animateOut` folds tighter and faster (700/45) then fades in 0.15 s and reports completion after 0.2 s. Both transitions play the shared [[impl-dial8-macos-services-hudsoundeffects-swift|flow]] open and close sounds, so audio and motion stay in step. The class also supplies the repeating breathe/glow/loading animations, the randomised ring axes used by [[impl-dial8-macos-components-hud-hudanimatedicon-swift|flow]], and the light/dark and green gradient palettes.
