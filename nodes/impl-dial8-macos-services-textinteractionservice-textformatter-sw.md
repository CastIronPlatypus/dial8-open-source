<!--stratified-action
{
  "created": 1793047501,
  "edges": [
    {
      "dst": "text-insertion",
      "reason": "reciprocal of text-insertion accomplished-by impl-dial8-macos-services-textinteractionservice-textformatter-sw",
      "type": "serves"
    },
    {
      "dst": "r-text-polish",
      "reason": "recovered by ingest: this file is where the behaviour behind r-text-polish is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Services/TextInteractionService/TextFormatter.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-textinteractionservice-textformatter-sw",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:15749",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0071",
  "version": 1
}
-->

Stateless-in-spirit text shaping that sits between the transcriber and the field, plus the distance metric the rest of the subsystem borrows. `cleanText` strips characters outside letters/digits/punctuation and collapses whitespace; `autoPunctuate` appends a period when a sentence ends bare; `removeOverlappingText` compares each new segment against the last five (`maxTrackedSegments`) and drops exact duplicates, >90 % near-duplicates and fully contained strings; `formatText` decides capitalisation and spacing relative to `lastInsertedText` and the new-session flag. `calculateTextSimilarity` is Levenshtein-based (with `levenshteinDistance`) and `findDivergencePoint` locates the rewrite boundary used when replacing temporary text. The only state is `trackedSegments`, cleared by `resetSegmentTracking()` on each new recording from [[impl-dial8-macos-services-textinteractionservice-textinsertionser|flow]]; [[impl-dial8-macos-services-textinteractionservice-repetitionhandle|flow]] and [[impl-dial8-macos-services-textinteractionservice-transcriptionres|flow]] both rely on it.
