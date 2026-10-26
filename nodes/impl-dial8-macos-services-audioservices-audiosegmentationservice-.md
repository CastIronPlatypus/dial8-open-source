<!--stratified-action
{
  "created": 1793047497,
  "edges": [
    {
      "dst": "audio-capture",
      "reason": "reciprocal of audio-capture accomplished-by impl-dial8-macos-services-audioservices-audiosegmentationservice-",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AudioServices/AudioSegmentationService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-audioservices-audiosegmentationservice-",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:2857",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0054",
  "version": 1
}
-->

`AudioSegmentationService` decides when a dictation becomes a file. In streaming mode, a silence event while recording (and not already stopping) calls [[impl-dial8-macos-services-audioservices-audiorecordingservice-swi|flow]]'s `startNewAudioSegment`, plays the ready cue through [[impl-dial8-macos-services-hudsoundeffects-swift]], waits 50 ms for the file to settle and enqueues the finished segment on [[impl-dial8-macos-services-audioservices-audiotranscriptionservice|flow]]; in block mode silence is explicitly ignored so one hotkey press stays one continuous file. `handleFinalSegment` transcribes the last segment only when speech was recently detected, and `handleAccumulatedText` flushes any streaming buffer through [[impl-dial8-macos-services-textinteractionservice-transcriptionres|flow]] when recording stops.
