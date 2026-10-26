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
    }
  ],
  "impl_path": "dial8 MacOS/Services/TextInteractionService/TranscriptionResultHandler.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-textinteractionservice-transcriptionres",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:10670",
  "retire_reason": "C5 interim: the 7 applyReplacements call sites go through applyReplacementsForCurrentModel, which passes TranscriptionModelID.current and skips replacements with a loud log when it is nil; TODO(rm-model-pinned-pipeline) threads the pinned model instead",
  "retired_at": 1793049387,
  "status": "retired",
  "stratum": "implementation",
  "uid": "n0075",
  "version": 1
}
-->

The single funnel between raw transcription and insertion, and the place where block mode accumulates text. It buffers segments in `accumulatedText` while [[impl-dial8-macos-services-audioservices-audiomanager-swift|flow]] is in block mode and flushes them when the mode switches or the recording ends. Each string passes [[impl-dial8-macos-services-textinteractionservice-transcriptioncle|flow]] when the user enabled AI cleaning and that cleaner is available; a throw is swallowed and the uncleaned text is used instead. Before insertion it applies `enableAutoPunctuation` through [[impl-dial8-macos-services-textinteractionservice-textformatter-sw|flow]], then runs every [[impl-dial8-macos-services-textreplacementservice-swift|flow]] substitution, and finally hands the string to [[impl-dial8-macos-services-textinteractionservice-textinsertionser|flow]] either per segment (streaming) or in one accumulated block.
