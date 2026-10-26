<!--stratified-action
{
  "created": 1793047492,
  "edges": [
    {
      "dst": "window-control",
      "reason": "reciprocal of window-control accomplished-by impl-dial8-macos-controllers-selectedtextoverlaycontroller-swift",
      "type": "serves"
    },
    {
      "dst": "r-replace-preview",
      "reason": "recovered by ingest: this file is where the behaviour behind r-replace-preview is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Controllers/SelectedTextOverlayController.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-controllers-selectedtextoverlaycontroller-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:6210",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0034",
  "version": 1
}
-->

Hosts the selected-text panel. It is an `NSWindowController` over a `NonActivatingPanel` whose `canBecomeKey`/`canBecomeMain` are false — borderless, transparent, at `floating + 10`, joining all spaces and ignoring cycle — with [[impl-dial8-macos-views-selectedtextview-swift]] as its content and HUD layout constants for size and corner radius. Being non-activating is the point: showing what Dial8 is about to replace must never steal focus from the app being dictated into. It attaches itself as a child window of the HUD (`attachToHUD`) so it travels with the HUD, and detaches in `deinit`; [[impl-dial8-macos-application-appdelegate-swift]] creates and dismisses it from the overlay notifications.
