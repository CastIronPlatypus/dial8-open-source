<!--stratified-action
{
  "created": 1793047505,
  "edges": [
    {
      "dst": "text-insertion",
      "reason": "reciprocal of text-insertion accomplished-by impl-dial8-macos-services-utils-transcriptionutils-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/Utils/TranscriptionUtils.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-utils-transcriptionutils-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:2000",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0087",
  "version": 1
}
-->

Parses the backend's segmented transcription payload: `extractTranscription(from:)` splits a stream of concatenated JSON objects, keeps the `transcript` field of each, trims it and joins them with single spaces, silently dropping malformed segments. Its only callers are the unused `sendAudioToBackend` helpers inside [[impl-dial8-macos-services-audioservices-audioprocessingqueueservi]] and [[impl-dial8-macos-services-audioservices-audiotranscriptionservice]], so it is dead in the local-only build and would only matter if the `/stt` backend path were revived.
