<!--stratified-action
{
  "created": 1793047487,
  "edges": [
    {
      "dst": "asset-catalog",
      "reason": "reciprocal of asset-catalog accomplished-by impl-dial8-macos-assets-2-xcassets-contents-json",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Assets 2.xcassets/Contents.json",
  "is_bead": true,
  "name": "impl-dial8-macos-assets-2-xcassets-contents-json",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:63",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0008",
  "version": 1
}
-->

Root manifest of the secondary `Assets 2.xcassets` catalog. It declares nothing but Xcode's author/version metadata, which is what makes the directory a compilable asset catalog; the actual contents are its child sets — the placeholder [[impl-dial8-macos-assets-2-xcassets-accentcolor-colorset-contents-|accent color]] and the [[impl-dial8-macos-assets-2-xcassets-appicon-appiconset-contents-js|iOS app icon]]. Neither child is referenced by the macOS bundle metadata, so this catalog ships nothing visible today.
