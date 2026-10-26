<!--stratified-action
{
  "created": 1793047502,
  "edges": [
    {
      "dst": "text-insertion",
      "reason": "reciprocal of text-insertion accomplished-by impl-dial8-macos-services-textinteractionservice-transcriptionres",
      "type": "serves"
    },
    {
      "dst": "r-text-polish",
      "reason": "recovered by ingest: this file is where the behaviour behind r-text-polish is implemented",
      "type": "validated-by"
    },
    {
      "dst": "rm-model-scoped-store",
      "reason": "reciprocal of rm-model-scoped-store accomplished-by impl-dial8-macos-services-textinteractionservice-transcriptionres",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/TextInteractionService/TranscriptionResultHandler.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-textinteractionservice-transcriptionres",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:10670",
  "retire_reason": "Splits block finishing into finishBlock(_:) async -> String (cleaning, auto-punctuation and pinned-model replacements, awaited) and @MainActor insertFinal(_:); the existing flush path reuses finishBlock.",
  "retired_at": 1793050833,
  "status": "retired",
  "stratum": "implementation",
  "succeeds": "impl-dial8-macos-services-textinteractionservice-transcriptionres@v1",
  "uid": "n0075",
  "version": 2
}
-->

The single funnel between raw transcription and insertion, and the place where block mode accumulates text. It buffers segments in `accumulatedText` while [[impl-dial8-macos-services-audioservices-audiomanager-swift|flow]] is in block mode and flushes them when the mode switches or the recording ends. Each string passes [[impl-dial8-macos-services-textinteractionservice-transcriptioncle|flow]] when the user enabled AI cleaning and that cleaner is available; a throw is swallowed and the uncleaned text is used instead. Before insertion it applies `enableAutoPunctuation` through [[impl-dial8-macos-services-textinteractionservice-textformatter-sw|flow]], then runs every [[impl-dial8-macos-services-textreplacementservice-swift|flow]] substitution, and finally hands the string to [[impl-dial8-macos-services-textinteractionservice-textinsertionser|flow]] either per segment (streaming) or in one accumulated block. Until the pinned model is carried from the router, every replacement pass uses the model active at insertion time and, when Whisper has no size selected, skips replacements and logs it loudly rather than guessing a model.
