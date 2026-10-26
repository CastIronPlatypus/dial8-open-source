<!--stratified-action
{
  "created": 1793047494,
  "edges": [
    {
      "dst": "audio-capture",
      "reason": "reciprocal of audio-capture accomplished-by impl-dial8-macos-services-audioservices-applespeechrecognizer-swi",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AudioServices/AppleSpeechRecognizer.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-audioservices-applespeechrecognizer-swi",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:10173",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0042",
  "version": 1
}
-->

`AppleSpeechRecognizer` supplies the speech/silence signal that makes pause detection possible, using `SFSpeechRecognizer` with `taskHint = .dictation` and partial results. It installs its own tap on the shared engine's input node, resets a one-shot silence timer on every non-empty transcription segment, and emits `onSpeechDetected`/`onSilenceDetected`; the threshold comes from the `pauseDetectionThreshold` default and can be updated live through the `PauseDetectionThresholdChanged` notification. Only errors outside `kAFAssistantErrorDomain` stop the session, so transient recogniser hiccups do not kill a recording. `startListening` refuses to run without authorisation or a running engine, and `stopListening` removes the tap, ends the request and cancels the task before clearing state — the tap lifecycle stays paired.
