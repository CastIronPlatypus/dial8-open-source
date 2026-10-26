<!--stratified-action
{
  "created": 1793047487,
  "edges": [
    {
      "dst": "asset-catalog",
      "reason": "reciprocal of asset-catalog accomplished-by impl-dial8-macos-assets-xcassets-appicon-appiconset-contents-json",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Assets.xcassets/AppIcon.appiconset/Contents.json",
  "is_bead": true,
  "name": "impl-dial8-macos-assets-xcassets-appicon-appiconset-contents-json",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:1301",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0009",
  "version": 1
}
-->

The macOS `AppIcon` appiconset: ten `mac` slots from 16x16 to 512x512@2x, each bound to a concrete `icon_<size>[@2x].png`, which is the full icon ladder Xcode expects for a Mac bundle. This is the icon the product advertises through `CFBundleIconName = AppIcon`, so it is what Finder, the Dock and the About panel render once the app is packaged; [[impl-dial8-macos-assets-xcassets-statusbaricon-imageset-contents-|the menu bar image]] is a separate, smaller artwork for the status item. Packaging and signing of the bundle that embeds it is handled by `scripts/release-dmg.sh`.
