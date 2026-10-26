<!--stratified-action
{
  "created": 1793047504,
  "edges": [
    {
      "dst": "app-support",
      "reason": "reciprocal of app-support accomplished-by impl-dial8-macos-services-transcriptionhistorymanager-swift",
      "type": "serves"
    },
    {
      "dst": "r-history-browse",
      "reason": "recovered by ingest: this file is where the behaviour behind r-history-browse is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Services/TranscriptionHistoryManager.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-transcriptionhistorymanager-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:1916",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0085",
  "version": 1
}
-->

Keeps the last five transcriptions in memory and mirrors them into `UserDefaults` as JSON, publishing `transcriptionHistory` for [[impl-dial8-macos-views-settings-transcriptionhistoryview-swift|flow]].

`addTranscription` drops whitespace-only results, inserts at the head and truncates to the cap before saving, so the newest entry is always index 0 and persistence is write-through on every add. Items are plain `TranscriptionHistoryItem` values, and `clearHistory` wipes both the array and the defaults key. There is no size or length limit beyond the item count, so five very long dictations are all retained verbatim.
