<!--stratified-action
{
  "created": 1793047488,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-hud-audiowaveformview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/HUD/AudioWaveformView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-hud-audiowaveformview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:4958",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0017",
  "version": 1
}
-->

Renders the HUD's live level meter: eight 3-point bars whose heights are recomputed from [[impl-dial8-macos-services-audioservices-audiolevelmonitor-swift|flow]]'s `smoothedLevel`, distributed with a sine phase offset and a slightly damped first bar so the meter reads as a wave rather than one flat pulse. It deliberately refuses to react during the first 200 ms and three updates after appearing, which prevents the setup transient from slamming the bars to full height. `WaveformBar` is a fixed-width white rounded rectangle that does no animation of its own, since values arrive already smoothed. `HorizontalWaveformView` is an alternative gradient-stroked sine path for the same level source, drawn with a repeating phase animation. The compact variant is embedded in the recording HUD via [[impl-dial8-macos-components-hud-hudstatusview-swift|flow]].
