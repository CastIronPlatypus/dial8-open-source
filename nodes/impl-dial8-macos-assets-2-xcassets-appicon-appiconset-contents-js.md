<!--stratified-action
{
  "created": 1793047486,
  "edges": [
    {
      "dst": "asset-catalog",
      "reason": "reciprocal of asset-catalog accomplished-by impl-dial8-macos-assets-2-xcassets-appicon-appiconset-contents-js",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Assets 2.xcassets/AppIcon.appiconset/Contents.json",
  "is_bead": true,
  "name": "impl-dial8-macos-assets-2-xcassets-appicon-appiconset-contents-js",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:607",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0007",
  "version": 1
}
-->

An iOS-style `AppIcon` appiconset: three `universal` 1024x1024 slots — the base icon plus `luminosity`/dark and `tinted` appearance variants — with no image filenames attached, so it is an unimplemented template. It lives in the secondary catalog that nothing in the macOS target's `Info.plist` names, unlike the shipped icon declared by [[impl-dial8-macos-assets-xcassets-appicon-appiconset-contents-json]]. Its only consumer would be an iOS target compiling this catalog.
