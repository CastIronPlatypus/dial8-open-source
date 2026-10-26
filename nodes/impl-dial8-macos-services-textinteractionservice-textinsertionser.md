<!--stratified-action
{
  "created": 1793047501,
  "edges": [
    {
      "dst": "text-insertion",
      "reason": "reciprocal of text-insertion accomplished-by impl-dial8-macos-services-textinteractionservice-textinsertionser",
      "type": "serves"
    },
    {
      "dst": "r-dictate-anywhere",
      "reason": "recovered by ingest: this file is where the behaviour behind r-dictate-anywhere is implemented",
      "type": "validated-by"
    },
    {
      "dst": "r-insertion-fallback",
      "reason": "recovered by ingest: this file is where the behaviour behind r-insertion-fallback is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Services/TextInteractionService/TextInsertionService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-textinteractionservice-textinsertionser",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:17048",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0072",
  "version": 1
}
-->

The front door that turns a finished transcript into text inside whatever app has focus. It owns the per-session bookkeeping — `lastInsertedText`, `streamingInsertedText`, `finalizedText`, `streamingInsertionStart` — and optionally registers an `NSTextField`/`NSTextView` for direct writes. A final result first asks [[impl-dial8-macos-services-textinteractionservice-repetitionhandle|flow]] whether the field has already fallen into a repetition loop; otherwise it runs [[impl-dial8-macos-services-textinteractionservice-textformatter-sw|flow]] for overlap removal and capitalisation, then either replaces the temporary streaming text or inserts new text. When there is no registered control it retries through [[impl-dial8-macos-services-textinteractionservice-accessibilitytex|flow]], whose current implementation short-circuits to [[impl-dial8-macos-services-textinteractionservice-clipboardtextins|flow]]; successful finals append a trailing space so consecutive pastes do not fuse into one word. `resetForNewRecording()` is the boundary that wipes all of this state when [[impl-dial8-macos-services-audioservices-audiomanager-swift|flow]] starts a new take.
