<!--stratified-action
{
  "created": 1793048009,
  "edges": [
    {
      "dst": "impl-dial8-macos-services-transcription-transcriptionengine-swift",
      "reason": "recovered by ingest: TranscriptionEngine.swift is one of the files that implements transcription-adapters",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-transcription-needlechunkmerger-swift",
      "reason": "recovered by ingest: NeedleChunkMerger.swift is one of the files that implements transcription-adapters",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-transcription-needleengine-swift",
      "reason": "recovered by ingest: NeedleEngine.swift is one of the files that implements transcription-adapters",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-transcription-needlelibrary-swift",
      "reason": "recovered by ingest: NeedleLibrary.swift is one of the files that implements transcription-adapters",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-transcription-wavreader-swift",
      "reason": "recovered by ingest: WAVReader.swift is one of the files that implements transcription-adapters",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-transcription-transcriptionerrorpresent",
      "reason": "recovered by ingest: TranscriptionErrorPresenter.swift is one of the files that implements transcription-adapters",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-whispermanager-swift",
      "reason": "recovered by ingest: WhisperManager.swift is one of the files that implements transcription-adapters",
      "type": "accomplished-by"
    },
    {
      "dst": "speech-to-text",
      "reason": "reciprocal of speech-to-text accomplished-by transcription-adapters",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "transcription-adapters",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "impl",
  "status": "drafting",
  "stratum": "components",
  "uid": "n0123",
  "version": 1
}
-->

The engine boundary: a router that inspects each recording, refuses recordings too short to hold speech, optionally keeps a copy, and dispatches to the bundled whisper.cpp executable, the in-process Needle library with windowed merging, or Apple's recognizer. WhisperManager also owns model download and readiness.


What answers that responsibility is the component set below: [[impl-dial8-macos-services-transcription-needlechunkmerger-swift]], [[impl-dial8-macos-services-transcription-needleengine-swift]], [[impl-dial8-macos-services-transcription-needlelibrary-swift]], [[impl-dial8-macos-services-transcription-transcriptionengine-swift]], [[impl-dial8-macos-services-transcription-transcriptionerrorpresent]], [[impl-dial8-macos-services-transcription-wavreader-swift]] and [[impl-dial8-macos-services-whispermanager-swift]] — each carries one part of it, and none of them exists for its own sake.
