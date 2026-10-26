<!--stratified-action
{
  "created": 1793047491,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-unifiedtoolbar-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/UnifiedToolbar.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-unifiedtoolbar-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:3224",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0029",
  "version": 1
}
-->

A declarative toolbar abstraction: `Config` carries a title plus leading, centre and trailing arrays of `Item` values, each holding an SF Symbol name, a tooltip title and a closure. `View` lays the three groups out with spacers, renders each item as a borderless 28-point icon button with `.help`, and paints the strip with a titlebar-material [[impl-dial8-macos-components-visualeffectview-swift|flow]] above a divider. A convenience `settingsConfig(showSettings:)` builds a title-plus-gear configuration, and a `shared` instance exists for callers. No view in the app currently composes it — settings is assembled from its own panes — so it is unused scaffolding for a future unified top bar.
