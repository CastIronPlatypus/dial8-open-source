<!--stratified-action
{
  "created": 1793047500,
  "edges": [
    {
      "dst": "text-insertion",
      "reason": "reciprocal of text-insertion accomplished-by impl-dial8-macos-services-textinteractionservice-directtextinsert",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/TextInteractionService/DirectTextInsertion.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-textinteractionservice-directtextinsert",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:28922",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0069",
  "version": 1
}
-->

Writes into `NSTextField`/`NSTextView` objects the app already holds, without Accessibility: it sets `stringValue`/`string`, manipulates the selected range, calls `sendAction`, and appends or replaces text relative to the cursor. Its heavy hitters are `resetTextFieldAndInsertFinalText` — which rebuilds the whole control from `finalizedText` plus the new sentence when reps have corrupted it — and `simulateKeypress` over `CGEvent`. Both are only reachable when a control has been registered on [[impl-dial8-macos-services-textinteractionservice-textinsertionser|flow]], and the reset path is what [[impl-dial8-macos-services-textinteractionservice-repetitionhandle|flow]] uses as its nuclear option.
