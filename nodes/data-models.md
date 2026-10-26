<!--stratified-action
{
  "created": 1793047996,
  "edges": [
    {
      "dst": "impl-dial8-macos-models-folder-swift",
      "reason": "recovered by ingest: Folder.swift is one of the files that implements data-models",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-models-hotkeyconfiguration-swift",
      "reason": "recovered by ingest: HotkeyConfiguration.swift is one of the files that implements data-models",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-models-transcriptionhistoryitem-swift",
      "reason": "recovered by ingest: TranscriptionHistoryItem.swift is one of the files that implements data-models",
      "type": "accomplished-by"
    },
    {
      "dst": "app-runtime",
      "reason": "reciprocal of app-runtime accomplished-by data-models",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "data-models",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "impl",
  "status": "drafting",
  "stratum": "components",
  "uid": "n0116",
  "version": 1
}
-->

The Codable value types the rest of the app persists: hotkey bindings, transcript history entries and the leftover meeting-note folder model. They are pure data plus encoding rules, with the folder model carrying its own JSON store.


What answers that responsibility is the component set below: [[impl-dial8-macos-models-folder-swift]], [[impl-dial8-macos-models-hotkeyconfiguration-swift]] and [[impl-dial8-macos-models-transcriptionhistoryitem-swift]] — each carries one part of it, and none of them exists for its own sake.
