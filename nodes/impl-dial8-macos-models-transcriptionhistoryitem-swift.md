<!--stratified-action
{
  "created": 1793047493,
  "edges": [
    {
      "dst": "data-models",
      "reason": "reciprocal of data-models accomplished-by impl-dial8-macos-models-transcriptionhistoryitem-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Models/TranscriptionHistoryItem.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-models-transcriptionhistoryitem-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:798",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0040",
  "version": 1
}
-->

The persisted unit of the transcript log: text, duration, timestamp and an id, `Codable` and `Identifiable` so [[impl-dial8-macos-services-transcriptionhistorymanager-swift]] can archive it to UserDefaults and [[impl-dial8-macos-views-settings-transcriptionhistoryview-swift|flow]] can list and copy entries. It carries no link back to the audio file or the engine that produced it, so history survives the recording being deleted.
