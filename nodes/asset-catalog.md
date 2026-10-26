<!--stratified-action
{
  "created": 1793047992,
  "edges": [
    {
      "dst": "impl-dial8-macos-assets-xcassets-contents-json",
      "reason": "recovered by ingest: Contents.json is one of the files that implements asset-catalog",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-assets-2-xcassets-accentcolor-colorset-contents-",
      "reason": "recovered by ingest: Contents.json is one of the files that implements asset-catalog",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-content-assets-xcassets-appicon-appiconset-conte",
      "reason": "recovered by ingest: Contents.json is one of the files that implements asset-catalog",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-assets-2-xcassets-appicon-appiconset-contents-js",
      "reason": "recovered by ingest: Contents.json is one of the files that implements asset-catalog",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-content-assets-xcassets-contents-json",
      "reason": "recovered by ingest: Contents.json is one of the files that implements asset-catalog",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-assets-2-xcassets-contents-json",
      "reason": "recovered by ingest: Contents.json is one of the files that implements asset-catalog",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-assets-xcassets-appicon-appiconset-contents-json",
      "reason": "recovered by ingest: Contents.json is one of the files that implements asset-catalog",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-preview-content-preview-assets-xcassets-contents",
      "reason": "recovered by ingest: Contents.json is one of the files that implements asset-catalog",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-assets-xcassets-statusbaricon-imageset-contents-",
      "reason": "recovered by ingest: Contents.json is one of the files that implements asset-catalog",
      "type": "accomplished-by"
    },
    {
      "dst": "app-runtime",
      "reason": "reciprocal of app-runtime accomplished-by asset-catalog",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "asset-catalog",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "impl",
  "status": "drafting",
  "stratum": "components",
  "uid": "n0114",
  "version": 1
}
-->

Image and colour catalogs consumed by the app (app icon, template menu-bar glyph) plus the duplicated and preview-only catalogs that no target reads. Declarative JSON, no logic.


What answers that responsibility is the component set below: [[impl-dial8-macos-assets-2-xcassets-accentcolor-colorset-contents-]], [[impl-dial8-macos-assets-2-xcassets-appicon-appiconset-contents-js]], [[impl-dial8-macos-assets-2-xcassets-contents-json]], [[impl-dial8-macos-assets-xcassets-appicon-appiconset-contents-json]], [[impl-dial8-macos-assets-xcassets-contents-json]], [[impl-dial8-macos-assets-xcassets-statusbaricon-imageset-contents-]], [[impl-dial8-macos-content-assets-xcassets-appicon-appiconset-conte]], [[impl-dial8-macos-content-assets-xcassets-contents-json]] and [[impl-dial8-macos-preview-content-preview-assets-xcassets-contents]] — each carries one part of it, and none of them exists for its own sake.
