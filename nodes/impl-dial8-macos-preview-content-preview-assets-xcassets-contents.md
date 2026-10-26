<!--stratified-action
{
  "created": 1793047494,
  "edges": [
    {
      "dst": "asset-catalog",
      "reason": "reciprocal of asset-catalog accomplished-by impl-dial8-macos-preview-content-preview-assets-xcassets-contents",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Preview Content/Preview Assets.xcassets/Contents.json",
  "is_bead": true,
  "name": "impl-dial8-macos-preview-content-preview-assets-xcassets-contents",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:63",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0041",
  "version": 1
}
-->

Empty asset catalog reserved for Xcode SwiftUI previews: only the author/version metadata, with no imagesets of its own. It is the default `DEVELOPMENT_ASSET_PATHS` target that lets views such as [[impl-dial8-macos-views-core-contentview-swift]] render in the canvas with preview-only resources, and it is excluded from Release builds, so it never reaches the shipped bundle.
