<!--stratified-action
{
  "created": 1793047510,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-settings-transcriptionhistoryview-swift",
      "type": "serves"
    },
    {
      "dst": "r-history-browse",
      "reason": "recovered by ingest: this file is where the behaviour behind r-history-browse is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Views/Settings/TranscriptionHistoryView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-settings-transcriptionhistoryview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:4916",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0106",
  "version": 1
}
-->

Lists past dictations from [[impl-dial8-macos-services-transcriptionhistorymanager-swift|flow]].transcriptionHistory, showing an empty state when nothing has been captured and otherwise one `TranscriptionHistoryItemView` per [[impl-dial8-macos-models-transcriptionhistoryitem-swift|flow]]. Tapping an entry copies its text to `NSPasteboard.general` and flips a `copiedItemId` that reverts after two seconds to flash the copied state. The list is capped at 600 points tall and scrolls, so long histories stay inside the settings pane.
