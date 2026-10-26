<!--stratified-action
{
  "created": 1793047492,
  "edges": [
    {
      "dst": "window-control",
      "reason": "reciprocal of window-control accomplished-by impl-dial8-macos-controllers-statusbarcontroller-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Controllers/StatusBarController.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-controllers-statusbarcontroller-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:6482",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0035",
  "version": 1
}
-->

Owns the menu-bar status item and the settings window — the app's front door once `.accessory` policy removes the Dock icon. Left click on the status button opens (or re-fronts) an `NSWindow` hosting [[impl-dial8-macos-views-core-contentview-swift]] with [[impl-dial8-macos-services-windowmanager-swift]] and [[impl-dial8-macos-services-audioservices-audiomanager-swift]] injected; right click builds a throwaway `NSMenu` holding only a Quit item and then nils `statusItem.menu` again so left click keeps opening settings. It holds the only strong reference keeping that window alive (`settingsWindowController`) and, as `NSWindowDelegate`, drops it on close. The status item's glyph is the template `StatusBarIcon` asset, so it follows menu-bar appearance.
