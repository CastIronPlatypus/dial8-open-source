<!--stratified-action
{
  "created": 1793047495,
  "edges": [
    {
      "dst": "audio-capture",
      "reason": "reciprocal of audio-capture accomplished-by impl-dial8-macos-services-audioservices-audiolevelmonitor-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AudioServices/AudioLevelMonitor.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-audioservices-audiolevelmonitor-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:4299",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0047",
  "version": 1
}
-->

`AudioLevelMonitor` is the singleton behind the waveform: `processAudioBuffer` runs `vDSP_rmsqv` over the first float channel, subtracts a 0.005 noise floor, takes a square root and a 0.8 power curve, amplifies by 5 and clamps to 0–1, publishing `currentLevel` and `smoothedLevel`. An 800 ms warm-up window suppresses the initial spike that would otherwise show a full bar before anyone speaks, and `historySize` is 1 so there is deliberately no averaging (the smoothing factor is dead). Buffers arrive from [[impl-dial8-macos-services-audioservices-audioengineservice-swift|flow]] through its `onAudioBuffer` hook, and `startMonitoring`/`stopMonitoring` reset history and levels so a new recording never inherits the previous bar height.
