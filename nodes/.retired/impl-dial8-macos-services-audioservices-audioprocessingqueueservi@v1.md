<!--stratified-action
{
  "created": 1793047496,
  "edges": [
    {
      "dst": "audio-capture",
      "reason": "reciprocal of audio-capture accomplished-by impl-dial8-macos-services-audioservices-audioprocessingqueueservi",
      "type": "serves"
    },
    {
      "dst": "r-dictate-anywhere",
      "reason": "recovered by ingest: this file is where the behaviour behind r-dictate-anywhere is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AudioServices/AudioProcessingQueueService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-audioservices-audioprocessingqueueservi",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1793038254:5819",
  "retire_reason": "Adds whenIdle(_:), which runs actions once nothing is queued or in flight and every finished transcription has been delivered; block-mode flush now depends on it instead of a queueLength poll that fired before slow transcriptions finished (debug-long-dictation-dropped.yaml).",
  "retired_at": 1793050539,
  "status": "retired",
  "stratum": "implementation",
  "uid": "n0051",
  "version": 1
}
-->

`AudioProcessingQueueService` is the single-threaded transcription drain: `addToProcessingQueue` appends on the main queue and immediately calls `processNextInQueue`, which refuses to re-enter while `isCurrentlyProcessing` and removes the oldest item. Each item is routed through [[impl-dial8-macos-services-transcription-transcriptionengine-swift|flow]] with the stored language, the source file is deleted whether or not transcription succeeded, and the text goes to [[impl-dial8-macos-services-audioservices-audiotranscriptionservice|flow]] while failures go to [[impl-dial8-macos-services-transcription-transcriptionerrorpresent]]. It also listens for the `AudioSegmentReadyForProcessing` notification, which is how [[impl-dial8-macos-services-audioservices-audiotranscriptionservice]] re-enters the queue. `sendAudioToBackend` still targets `http://localhost:8180/stt` but has no caller — dead code left from the server-backed path.
