<!--stratified-action
{
  "created": 1793047506,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-core-contentview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Views/Core/ContentView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-core-contentview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:939",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0092",
  "version": 1
}
-->

Holds the app's single window body: a [[impl-dial8-macos-views-settings-unifiedsettingsview-swift|flow]] filling a minimum 600×500 frame, with the injected [[impl-dial8-macos-services-windowmanager-swift]] environment object as its only state. The file also defines a `safeToolbar` view modifier that wraps arbitrary content in an automatic-placement toolbar item, so any screen can add toolbar controls without repeating the ToolbarItem boilerplate. A preview provider constructs a throwaway WindowManager purely so the canvas renders.
