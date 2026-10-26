<!--stratified-action
{
  "created": 1793047497,
  "edges": [
    {
      "dst": "audio-capture",
      "reason": "reciprocal of audio-capture accomplished-by impl-dial8-macos-services-audioservices-audiotranscriptionservice",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AudioServices/AudioTranscriptionService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-audioservices-audiotranscriptionservice",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1793038254:7516",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0057",
  "version": 1
}
-->

`AudioTranscriptionService` is the shared hand-off point between audio and text. Its initialiser forces the local Whisper path on, starts [[impl-dial8-macos-services-whispermanager-swift]] setup and touches [[impl-dial8-macos-services-transcription-needleengine-swift]] so the bundled model loads before the first dictation, then mirrors `isReady` into `whisperModelIsReady`. `handleTranscriptionResult` accumulates temporary text locally and forwards final text to [[impl-dial8-macos-services-textinteractionservice-transcriptionres|flow]]; `processCurrentAudioFile` runs one file through [[impl-dial8-macos-services-transcription-transcriptionengine-swift|flow]] and forwards the result the same way. `addToProcessingQueue` no longer processes anything itself — it posts `AudioSegmentReadyForProcessing` for [[impl-dial8-macos-services-audioservices-audioprocessingqueueservi|flow]] — and `sendAudioToBackend` (`localhost:8180/stt`, parsed by [[impl-dial8-macos-services-utils-transcriptionutils-swift]]) is likewise unreferenced.
