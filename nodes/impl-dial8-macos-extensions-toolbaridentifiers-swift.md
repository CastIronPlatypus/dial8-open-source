<!--stratified-action
{
  "created": 1793047493,
  "edges": [
    {
      "dst": "app-support",
      "reason": "reciprocal of app-support accomplished-by impl-dial8-macos-extensions-toolbaridentifiers-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Extensions/ToolbarIdentifiers.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-extensions-toolbaridentifiers-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:169",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0036",
  "version": 1
}
-->

Declares the single `NSToolbarItem.Identifier` the app names — `returnToMainApp`, raw value `ReturnToMainApp` — so toolbar chrome can refer to an item without a string literal. It takes no input and produces only that constant; no call site in the current targets references it, so it is a reserved identifier rather than a wired affordance. The windows whose toolbars would consume it are owned by [[impl-dial8-macos-controllers-statusbarcontroller-swift|flow]], which builds the settings window from SwiftUI content.
