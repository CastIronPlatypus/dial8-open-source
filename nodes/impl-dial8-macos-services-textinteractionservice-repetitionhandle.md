<!--stratified-action
{
  "created": 1793047500,
  "edges": [
    {
      "dst": "text-insertion",
      "reason": "reciprocal of text-insertion accomplished-by impl-dial8-macos-services-textinteractionservice-repetitionhandle",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/TextInteractionService/RepetitionHandler.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-textinteractionservice-repetitionhandle",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:12830",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0070",
  "version": 1
}
-->

The guard against Whisper loop-hallucination, where the same clause repeats until the field fills up. `detectAndFixProblematicPattern` reads the live control's contents, and `hasRepeatedPhrases` scores several shapes of degeneration: identical halves of the text, adjacent near-identical sentences, phrases repeating at 3–6 word widths, and the same word three times in a row. When something trips, `handleProblematicRepetitionPattern` prefers the first substantial sentence and otherwise dedupes sentences at a 0.7 similarity threshold. The repair itself is applied through [[impl-dial8-macos-services-textinteractionservice-directtextinsert|flow]]'s full-field reset, and every similarity comparison comes from [[impl-dial8-macos-services-textinteractionservice-textformatter-sw|flow]]; the handler is consulted first on each final result by [[impl-dial8-macos-services-textinteractionservice-textinsertionser|flow]].
