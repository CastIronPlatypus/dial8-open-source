<!--stratified-action
{
  "created": 1793047503,
  "edges": [
    {
      "dst": "transcription-adapters",
      "reason": "reciprocal of transcription-adapters accomplished-by impl-dial8-macos-services-transcription-needlechunkmerger-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/Transcription/NeedleChunkMerger.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-transcription-needlechunkmerger-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1793038254:4868",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0079",
  "version": 1
}
-->

Pure windowing and seam-stitching maths for long recordings: `windows` produces 30 s slices with a 5 s hop overlap, `tokens` re-bases per-window word times onto the whole-recording clock and clamps them to the window, and `merge` walks the results joining each pair.

Seam resolution prefers evidence over guesswork — it finds the longest shared run of normalised words (at least two) across the overlap and splices there; failing that, timed tokens are split at the overlap midpoint; failing both it keeps both sides and logs the unmerged seam, which is the only case that can duplicate words. Untimed engines fall back to a 20-token head/tail span, so accuracy degrades gracefully rather than dropping text. Consumed only by [[impl-dial8-macos-services-transcription-needleengine-swift|flow]].
