<!--stratified-action
{
  "created": 1793047487,
  "edges": [
    {
      "dst": "asset-catalog",
      "reason": "reciprocal of asset-catalog accomplished-by impl-dial8-macos-assets-xcassets-statusbaricon-imageset-contents-",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Assets.xcassets/StatusBarIcon.imageset/Contents.json",
  "is_bead": true,
  "name": "impl-dial8-macos-assets-xcassets-statusbaricon-imageset-contents-",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:928",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0011",
  "version": 1
}
-->

`StatusBarIcon` imageset: universal 1x/2x/3x slots plus `luminosity`/dark variants, flagged `template-rendering-intent = template` so macOS tints the artwork to match the menu bar instead of drawing its colors. Only the 1x slot names a file (`icon_512x512@2x.png`), so higher scales fall back to it. The image is the glyph of the status item that [[impl-dial8-macos-controllers-statusbarcontroller-swift|flow]] installs, and therefore the user's entry point into the app's menu and settings.
