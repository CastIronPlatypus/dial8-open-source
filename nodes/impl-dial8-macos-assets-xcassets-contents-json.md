<!--stratified-action
{
  "created": 1793047487,
  "edges": [
    {
      "dst": "asset-catalog",
      "reason": "reciprocal of asset-catalog accomplished-by impl-dial8-macos-assets-xcassets-contents-json",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Assets.xcassets/Contents.json",
  "is_bead": true,
  "name": "impl-dial8-macos-assets-xcassets-contents-json",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:63",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0010",
  "version": 1
}
-->

Root manifest of the primary `Assets.xcassets` catalog, carrying only Xcode's author/version metadata — enough to make the folder a compiled asset catalog. Its children are the real shipped artwork: the [[impl-dial8-macos-assets-xcassets-appicon-appiconset-contents-json|mac app icon ladder]] used for the bundle icon and the [[impl-dial8-macos-assets-xcassets-statusbaricon-imageset-contents-|template status bar image]] used by the menu bar item.
