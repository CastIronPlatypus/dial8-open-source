<!--stratified-action
{
  "created": 1793047492,
  "edges": [
    {
      "dst": "asset-catalog",
      "reason": "reciprocal of asset-catalog accomplished-by impl-dial8-macos-content-assets-xcassets-contents-json",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Content/Assets.xcassets/Contents.json",
  "is_bead": true,
  "name": "impl-dial8-macos-content-assets-xcassets-contents-json",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:63",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0033",
  "version": 1
}
-->

Root manifest of the `Content/Assets.xcassets` catalog, holding only Xcode author/version metadata. It exists to make `Content/` a valid asset catalog, and its sole child is the duplicated [[impl-dial8-macos-content-assets-xcassets-appicon-appiconset-conte|app icon set]]. Nothing in the macOS target or its `Info.plist` points here, so this catalog is inert with respect to what the shipped app displays.
