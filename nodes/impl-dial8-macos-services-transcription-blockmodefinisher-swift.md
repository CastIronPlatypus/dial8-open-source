<!--stratified-action
{
  "created": 1793050843,
  "edges": [
    {
      "dst": "r-dictate-anywhere",
      "reason": "a block-mode key press must end with its words typed at the cursor, however long the dictation",
      "type": "validated-by"
    }
  ],
  "is_bead": true,
  "name": "impl-dial8-macos-services-transcription-blockmodefinisher-swift",
  "node_type": "impl",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0165",
  "version": 1
}
-->

BlockModeFinisher.swift serves [[text-delivery|serves|it delivers each block-mode key press's transcript to the cursor]]. It finishes one key press as a single awaited sequence: it transcribes each finalized recording in order through [[impl-dial8-macos-services-transcription-transcriptionengine-swift|flow|awaits the async transcribe so text exists before anything uses it]], then has [[impl-dial8-macos-services-textinteractionservice-transcriptionres|flow|awaits finishBlock for cleaning and pinned-model replacements, then insertFinal]] clean and insert it. Each step starts only after the one it depends on returns, which replaces the 100 ms queue poll that dropped dictations slower than one tick. It is called by [[impl-dial8-macos-services-audioservices-audiomanager-swift|relates-to|block-mode stop hands it the key press's finalized recordings]]. Failed recordings surface through TranscriptionErrorPresenter; silence inserts nothing.
