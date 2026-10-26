<!--stratified-action
{
  "created": 1793047496,
  "edges": [
    {
      "dst": "audio-capture",
      "reason": "reciprocal of audio-capture accomplished-by impl-dial8-macos-services-audioservices-audiorecordingservice-swi",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AudioServices/AudioRecordingService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-audioservices-audiorecordingservice-swi",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1793038254:5876",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0052",
  "version": 1
}
-->

`AudioRecordingService` is the file-producing half of recording: `beginRecording()` creates a UUID-named WAV in the temporary directory at 16 kHz mono linear PCM — the format [[impl-dial8-macos-services-transcription-transcriptionengine-swift|flow]] expects — and `stopRecording` waits half a second plus a further 0.3 s sleep so trailing speech is captured before stopping the [[impl-dial8-macos-services-audioservices-audioengineservice-swift|flow]]-driven recorder. It refuses to report a segment until the recorder has actually been stopped, because `AVAudioRecorder` only writes WAV sizes on `stop()`; `startNewAudioSegment` therefore starts the new recorder first and stops the old one before returning its URL, an invariant [[impl-dial8-macos-services-audioservices-audiosegmentationservice-|flow]] and [[impl-dial8-macos-services-audioservices-audiomanager-swift]] rely on. `withFinalProcessing: false` deletes the file instead of handing it back, and `isStoppingRecording` stays set across the delay so new speech events cannot race the stop.
