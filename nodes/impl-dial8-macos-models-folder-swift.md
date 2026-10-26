<!--stratified-action
{
  "created": 1793047493,
  "edges": [
    {
      "dst": "data-models",
      "reason": "reciprocal of data-models accomplished-by impl-dial8-macos-models-folder-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Models/Folder.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-models-folder-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:5808",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0038",
  "version": 1
}
-->

A meeting-note folder model and its JSON store. `Folder` is `ObservableObject` + `Codable` with id, name, colour (hex-encoded so a SwiftUI `Color` survives JSON), `parentId` and `noteIds`; `FolderStorage.shared` saves and loads the whole array. Nothing in the dictation path constructs or reads either type at HEAD — it is leftover from the note-organising feature and is not wired to any view or service, so it has no incoming flow edges.
