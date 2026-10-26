<!--stratified-action
{
  "created": 1793048010,
  "edges": [
    {
      "dst": "impl-dial8-macos-controllers-statusbarcontroller-swift",
      "reason": "recovered by ingest: StatusBarController.swift is one of the files that implements window-control",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-controllers-selectedtextoverlaycontroller-swift",
      "reason": "recovered by ingest: SelectedTextOverlayController.swift is one of the files that implements window-control",
      "type": "accomplished-by"
    },
    {
      "dst": "user-interface",
      "reason": "reciprocal of user-interface accomplished-by window-control",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "window-control",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "impl",
  "status": "drafting",
  "stratum": "components",
  "uid": "n0124",
  "version": 1
}
-->

The two AppKit window owners outside SwiftUI: the menu-bar status item that fronts the settings window, and the non-activating selected-text panel that rides as a child of the HUD so it can never steal focus.


What answers that responsibility is the component set below: [[impl-dial8-macos-controllers-selectedtextoverlaycontroller-swift]] and [[impl-dial8-macos-controllers-statusbarcontroller-swift]] — each carries one part of it, and none of them exists for its own sake.
