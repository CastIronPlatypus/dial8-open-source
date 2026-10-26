<!--stratified-action
{
  "created": 1793047993,
  "edges": [
    {
      "dst": "impl-dial8-macos-services-audioservices-audiosegmentationservice-",
      "reason": "recovered by ingest: AudioSegmentationService.swift is one of the files that implements audio-capture",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-audioservices-applespeechrecognizer-swi",
      "reason": "recovered by ingest: AppleSpeechRecognizer.swift is one of the files that implements audio-capture",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-audioservices-audioengineservice-swift",
      "reason": "recovered by ingest: AudioEngineService.swift is one of the files that implements audio-capture",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-audioservices-audiopermissionservice-sw",
      "reason": "recovered by ingest: AudioPermissionService.swift is one of the files that implements audio-capture",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-audioservices-audiohudservice-swift",
      "reason": "recovered by ingest: AudioHUDService.swift is one of the files that implements audio-capture",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-audioservices-audiohealthservice-swift",
      "reason": "recovered by ingest: AudioHealthService.swift is one of the files that implements audio-capture",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-audioservices-audiocleanupservice-swift",
      "reason": "recovered by ingest: AudioCleanupService.swift is one of the files that implements audio-capture",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-audioservices-audiorecordingservice-swi",
      "reason": "recovered by ingest: AudioRecordingService.swift is one of the files that implements audio-capture",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-audioservices-audioprocessingqueueservi",
      "reason": "recovered by ingest: AudioProcessingQueueService.swift is one of the files that implements audio-capture",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-audioservices-audionotificationservice-",
      "reason": "recovered by ingest: AudioNotificationService.swift is one of the files that implements audio-capture",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-audioservices-audiosessionservice-swift",
      "reason": "recovered by ingest: AudioSessionService.swift is one of the files that implements audio-capture",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-audioservices-audiotranscriptionservice",
      "reason": "recovered by ingest: AudioTranscriptionService.swift is one of the files that implements audio-capture",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-audioservices-audiolevelmonitor-swift",
      "reason": "recovered by ingest: AudioLevelMonitor.swift is one of the files that implements audio-capture",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-audioservices-audiorecoveryservice-swif",
      "reason": "recovered by ingest: AudioRecoveryService.swift is one of the files that implements audio-capture",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-audioservices-audiomanager-swift",
      "reason": "recovered by ingest: AudioManager.swift is one of the files that implements audio-capture",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-audioservices-audiospeechdetectionservi",
      "reason": "recovered by ingest: AudioSpeechDetectionService.swift is one of the files that implements audio-capture",
      "type": "accomplished-by"
    },
    {
      "dst": "dictation-capture",
      "reason": "reciprocal of dictation-capture accomplished-by audio-capture",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "audio-capture",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "impl",
  "status": "drafting",
  "stratum": "components",
  "uid": "n0115",
  "version": 1
}
-->

Everything between the microphone and a finished WAV: engine setup and conversion to 16 kHz mono, recording and segment rotation, level metering, speech/silence policy, permission gating, health and recovery, and the serial queue that hands each finished file to transcription.


What answers that responsibility is the component set below: [[impl-dial8-macos-services-audioservices-applespeechrecognizer-swi]], [[impl-dial8-macos-services-audioservices-audiocleanupservice-swift]], [[impl-dial8-macos-services-audioservices-audioengineservice-swift]], [[impl-dial8-macos-services-audioservices-audiohealthservice-swift]], [[impl-dial8-macos-services-audioservices-audiohudservice-swift]], [[impl-dial8-macos-services-audioservices-audiolevelmonitor-swift]], [[impl-dial8-macos-services-audioservices-audiomanager-swift]], [[impl-dial8-macos-services-audioservices-audionotificationservice-]], [[impl-dial8-macos-services-audioservices-audiopermissionservice-sw]], [[impl-dial8-macos-services-audioservices-audioprocessingqueueservi]], [[impl-dial8-macos-services-audioservices-audiorecordingservice-swi]], [[impl-dial8-macos-services-audioservices-audiorecoveryservice-swif]], [[impl-dial8-macos-services-audioservices-audiosegmentationservice-]], [[impl-dial8-macos-services-audioservices-audiosessionservice-swift]], [[impl-dial8-macos-services-audioservices-audiospeechdetectionservi]] and [[impl-dial8-macos-services-audioservices-audiotranscriptionservice]] — each carries one part of it, and none of them exists for its own sake.
