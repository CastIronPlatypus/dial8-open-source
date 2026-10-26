<!--stratified-action
{
  "created": 1793047492,
  "edges": [
    {
      "dst": "asset-catalog",
      "reason": "reciprocal of asset-catalog accomplished-by impl-dial8-macos-content-assets-xcassets-appicon-appiconset-conte",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Content/Assets.xcassets/AppIcon.appiconset/Contents.json",
  "is_bead": true,
  "name": "impl-dial8-macos-content-assets-xcassets-appicon-appiconset-conte",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:1302",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0032",
  "version": 1
}
-->

A second copy of the macOS `AppIcon` appiconset, again with concrete `icon_*png` files from 16x16 to 512x512@2x, living under `Content/` rather than beside the app sources. Its one structural difference is a `64x64@2x` file declared at the 128x128 size, an artifact of duplicating the set. Because `Content/` is a plain folder in the project tree, this catalog is not the one the macOS target compiles for its bundle icon — that role belongs to [[impl-dial8-macos-assets-xcassets-appicon-appiconset-contents-json|the primary catalog]], and the duplicate is dead weight carried along with the folder.
