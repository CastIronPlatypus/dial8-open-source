<!--stratified-action
{
  "created": 1793047501,
  "edges": [
    {
      "dst": "text-insertion",
      "reason": "reciprocal of text-insertion accomplished-by impl-dial8-macos-services-textinteractionservice-transcriptioncle",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/TextInteractionService/TranscriptionCleaner.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-textinteractionservice-transcriptioncle",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:8500",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0074",
  "version": 1
}
-->

The optional AI pass over raw transcripts: it rewrites dictation into cleaner prose, dropping filler words and honouring the user's `selectedLanguage` and `selectedTone` defaults. Availability is doubly guarded — the file compiles `FoundationModels` only `#if canImport`, and `cleanTranscription` returns the trimmed input unless the process is on macOS 26 or later, and `isAvailable()` lets callers skip the round trip entirely. Short strings (under three characters) and empty text pass through untouched, and any thrown error is the caller's cue to insert the uncleaned text. Its only consumer is [[impl-dial8-macos-services-textinteractionservice-transcriptionres|flow]], which runs it before punctuation and replacements; `enableTranscriptionCleaning` in settings is the user-facing switch.
