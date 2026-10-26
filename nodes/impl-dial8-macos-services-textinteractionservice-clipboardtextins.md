<!--stratified-action
{
  "created": 1793047500,
  "edges": [
    {
      "dst": "text-insertion",
      "reason": "reciprocal of text-insertion accomplished-by impl-dial8-macos-services-textinteractionservice-clipboardtextins",
      "type": "serves"
    },
    {
      "dst": "r-insertion-fallback",
      "reason": "recovered by ingest: this file is where the behaviour behind r-insertion-fallback is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Services/TextInteractionService/ClipboardTextInsertion.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-textinteractionservice-clipboardtextins",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:7350",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0068",
  "version": 1
}
-->

The last-resort insertion strategy and, in practice, the one that fires for nearly every dictation. It snapshots `NSPasteboard.general` into `originalClipboardContent`, writes the transcript as a string, synthesises ⌘V with `CGEvent` keyboard events, and then restores the user's clipboard so dictation does not clobber whatever they had copied. `preserveClipboard` controls whether the save/restore pair runs at all, and the class tracks `hasStoredClipboard` to avoid restoring stale content. It is called by [[impl-dial8-macos-services-textinteractionservice-accessibilitytex|flow]] and, through it, by [[impl-dial8-macos-services-textinteractionservice-textinsertionser|flow]]; because it drives the global pasteboard it must always run on the main thread, which is why every caller hops there first.
