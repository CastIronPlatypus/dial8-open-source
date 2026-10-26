<!--stratified-action
{
  "created": 1793047494,
  "edges": [
    {
      "dst": "audio-capture",
      "reason": "reciprocal of audio-capture accomplished-by impl-dial8-macos-services-audioservices-audioengineservice-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AudioServices/AudioEngineService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-audioservices-audioengineservice-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:9916",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0044",
  "version": 1
}
-->

`AudioEngineService` wraps one AVAudioEngine owned by [[impl-dial8-macos-services-audioservices-audiomanager-swift|flow]] and exports a three-state machine (inactive / warmStandby / streaming) plus an `onAudioBuffer` tap. `setupAudioEngine()` builds a mixer node used purely as a conversion point: the native input format is tapped at 1024 frames, run through an `AVAudioConverter` into mono 16 kHz float32, and handed to the callback — the format [[impl-dial8-macos-services-audioservices-audiorecordingservice-swi|flow]] and [[impl-dial8-macos-services-audioservices-applespeechrecognizer-swi]] depend on. Every failure path (start failure, configuration change, `reconfigureEngine`) goes through stop-then-rebuild with a bounded recovery ladder of 0.5/1/2 s, and `stopEngine` removes taps, the notification observer and all references so a stale engine cannot keep a tap installed. `isConfigurationPending` suppresses buffer delivery and duplicate reconfiguration while a rebuild is in flight.
