<!--stratified-action
{
  "created": 1793047497,
  "edges": [
    {
      "dst": "audio-capture",
      "reason": "reciprocal of audio-capture accomplished-by impl-dial8-macos-services-audioservices-audiospeechdetectionservi",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AudioServices/AudioSpeechDetectionService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-audioservices-audiospeechdetectionservi",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:4153",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0056",
  "version": 1
}
-->

`AudioSpeechDetectionService` turns [[impl-dial8-macos-services-audioservices-applespeechrecognizer-swi|flow]] callbacks into recorder-level policy. On speech it backdates `lastSpeechDetectedTime` by three seconds so the segment boundary includes lead-in audio, sets `isSpeechDetected` and fires `onSpeechDetected`; on silence it clears the flag, notifies [[impl-dial8-macos-services-textinteractionservice-transcriptionres|flow]] via `handleSilenceDetected()` and fires `onSilenceDetected`, which is the edge [[impl-dial8-macos-services-audioservices-audiosegmentationservice-|flow]] turns into a rotated segment. `setRecordingMode` forwards the mode so the recogniser can pick its pause threshold, and `hasSpeechBeenDetectedRecently(threshold:)` is the guard that decides whether a final segment is worth transcribing. State is reset on `startSpeechDetection` so a new take does not inherit the previous silence timestamp.
