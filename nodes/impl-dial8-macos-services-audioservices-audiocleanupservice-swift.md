<!--stratified-action
{
  "created": 1793047494,
  "edges": [
    {
      "dst": "audio-capture",
      "reason": "reciprocal of audio-capture accomplished-by impl-dial8-macos-services-audioservices-audiocleanupservice-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AudioServices/AudioCleanupService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-audioservices-audiocleanupservice-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:1840",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0043",
  "version": 1
}
-->

`AudioCleanupService` puts the microphone back to sleep: `scheduleCleanup()` cancels any pending work item and arranges one `performFullCleanup()` after a 30 s idle delay, but only if [[impl-dial8-macos-services-audioservices-audioengineservice-swift|flow]] is still in `warmStandby`, so a recording that starts in the meantime is never torn down. `cancelCleanup()` is called at the head of [[impl-dial8-macos-services-audioservices-audiomanager-swift]]'s `startRecording`, which is what makes the delay a debounce rather than a timer that fires mid-dictation. The work item is cancelled in `deinit`.
