<!--stratified-action
{
  "created": 1793047488,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-common-editabletitle-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/Common/EditableTitle.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-common-editabletitle-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:2636",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0014",
  "version": 1
}
-->

An inline-editable heading: in display mode it renders the title inside a `TitleButtonStyle` button, and in edit mode a focused `TextField` seeded from the current title. `startEditing` resigns any existing `NSTextView` first responder through `NSApplication.shared.keyWindow` and then re-focuses on the next run-loop turn, which is the workaround for SwiftUI focus hand-off inside an AppKit window. `saveTitle` refuses empty input, writes back through the `title` binding, calls the `onSave` closure and clears `isEditing`; focus loss and submit both route through it. The component is generic and has no call sites in the current app.
