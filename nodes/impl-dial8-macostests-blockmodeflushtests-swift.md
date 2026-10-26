<!--stratified-action
{
  "created": 1793050861,
  "edges": [
    {
      "dst": "r-dictate-anywhere",
      "reason": "proves a block-mode key press inserts its whole transcript, once, only after transcription completes",
      "type": "validated-by"
    }
  ],
  "is_bead": true,
  "name": "impl-dial8-macostests-blockmodeflushtests-swift",
  "node_type": "impl",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0166",
  "version": 1
}
-->

BlockModeFlushTests.swift serves [[rm-test-harness|serves|it is one of the harness's real-engine integration tests]] as the regression test for dropped long dictations. Through [[impl-dial8-macostests-fixtures-swift|flow|real suites and the real testing-123.wav fixture]] it drives [[impl-dial8-macos-services-transcription-blockmodefinisher-swift|flow|runs the real Needle engine end to end]] with a captured insert hook, so no keystrokes are sent. It checks the transcript is inserted exactly once with the right text, that two recordings join in order, and that silence inserts nothing. It runs in [[impl-dial8-macostests-target-config|relates-to|part of the dial8 MacOSTests target]].
