<!--stratified-action
{
  "created": 1793047496,
  "edges": [
    {
      "dst": "audio-capture",
      "reason": "reciprocal of audio-capture accomplished-by impl-dial8-macos-services-audioservices-audiorecoveryservice-swif",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AudioServices/AudioRecoveryService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-audioservices-audiorecoveryservice-swif",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:2820",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0053",
  "version": 1
}
-->

`AudioRecoveryService` retries the audio engine away from the code path that needed it: `attemptRecovery()` refuses to run concurrently, announces itself through `onRecoveryStarted`, and walks delays of 0.5, 1.0 and 2.0 s, each attempt stopping and re-setuping [[impl-dial8-macos-services-audioservices-audioengineservice-swift|flow]] before calling `startEngine()`. Success ends the loop and fires `onRecoverySucceeded`; exhaustion fires `onRecoveryFailed`; `cancelRecovery()` flips the guard so a pending `asyncAfter` bails out instead of resurrecting a dead engine. [[impl-dial8-macos-services-audioservices-audiomanager-swift]] uses the started/succeeded callbacks to restart streaming capture once recovery lands.
