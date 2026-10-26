<!--stratified-action
{
  "created": 1793047489,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-hud-hudanimatedicon-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/HUD/HUDAnimatedIcon.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-hud-hudanimatedicon-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:6599",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0019",
  "version": 1
}
-->

The HUD's animated icon: an SF Symbol layered over one or two gradient-stroked rings whose axis, rotation, blur, shadow and scale are read from [[impl-dial8-macos-components-hud-hudanimationstate-swift|flow]]. When the icon is `character.cursor.ibeam` it draws two rings on independently randomised axes; every other icon gets a single tilted ring at 1.6× scale. Colour is driven by [[impl-dial8-macos-services-audioservices-audiomanager-swift|flow]]'s `isSpeechDetected` — green gradient and faster rotation while speech is present — and ring speed also rises while `isAudioSetupInProgress`, so the same view communicates both "listening" and "starting up". Gradients are masked into the symbol twice with blurred overlays to fake a glow, and the whole icon breathes via `breatheScale`.
