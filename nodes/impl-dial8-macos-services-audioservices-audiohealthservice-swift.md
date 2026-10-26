<!--stratified-action
{
  "created": 1793047495,
  "edges": [
    {
      "dst": "audio-capture",
      "reason": "reciprocal of audio-capture accomplished-by impl-dial8-macos-services-audioservices-audiohealthservice-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AudioServices/AudioHealthService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-audioservices-audiohealthservice-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:1286",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0046",
  "version": 1
}
-->

`AudioHealthService` is the periodic watchdog: a five-minute repeating `Timer` calls `performHealthCheck()`, which invokes `onHealthCheck`, `checkPermissions` and `checkAudioEngineState` on the main queue. It owns no state beyond that timer — the closures are installed by [[impl-dial8-macos-services-audioservices-audiomanager-swift|flow]], which skips permission checks while recording and rebuilds the engine only when the engine state is `inactive`. The initialiser starts the timer immediately, so a manager that forgets `cleanup()` keeps a five-minute heartbeat alive; `cleanup()` and `deinit` invalidate it.
