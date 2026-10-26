<!--stratified-action
{
  "created": 1793047495,
  "edges": [
    {
      "dst": "audio-capture",
      "reason": "reciprocal of audio-capture accomplished-by impl-dial8-macos-services-audioservices-audiomanager-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AudioServices/AudioManager.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-audioservices-audiomanager-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1793038254:30666",
  "retire_reason": "Block-mode stop and device-change rebind now collect the key press's finalized recordings and hand them to BlockModeFinisher as one awaited sequence; block mode no longer uses the processing queue, whenIdle or any poll. Streaming mode keeps the queue.",
  "retired_at": 1793050860,
  "status": "retired",
  "stratum": "implementation",
  "succeeds": "impl-dial8-macos-services-audioservices-audiomanager-swift@v1",
  "uid": "n0048",
  "version": 2
}
-->

`AudioManager` is the recording orchestrator. It owns the service graph — [[impl-dial8-macos-services-audioservices-audioengineservice-swift|flow]] for the AVAudioEngine, [[impl-dial8-macos-services-audioservices-audiorecordingservice-swi|flow]] for the 16 kHz WAV segments, [[impl-dial8-macos-services-audioservices-audiospeechdetectionservi|flow]] for pause detection, [[impl-dial8-macos-services-audioservices-audiotranscriptionservice|flow]], [[impl-dial8-macos-services-audioservices-audioprocessingqueueservi|flow]], and the peripheral [[impl-dial8-macos-services-audioservices-audiosessionservice-swift]], [[impl-dial8-macos-services-audioservices-audiopermissionservice-sw]], [[impl-dial8-macos-services-audioservices-audiohealthservice-swift]], [[impl-dial8-macos-services-audioservices-audiocleanupservice-swift]], [[impl-dial8-macos-services-audioservices-audiorecoveryservice-swif]], [[impl-dial8-macos-services-audioservices-audiosegmentationservice-]] and [[impl-dial8-macos-services-audioservices-audiohudservice-swift]]. `startRecording(preserveAccumulatedText:)` shows the HUD before any audio work, requests microphone permission, then builds the engine and only then begins the recorder, so the user gets immediate feedback while a denial quietly hides the HUD again. `stopRecordingAndSendAudio()` finalises the file, enqueues it on the processing queue, and in block mode starts a 100 ms timer that flushes accumulated text once the queue drains. Engine failures are retried up to three times before the HUD is torn down, and interruptions, default-device changes and engine reconfigurations all funnel through `rebindActiveRecording`, which rotates the segment so in-flight speech is not lost.
