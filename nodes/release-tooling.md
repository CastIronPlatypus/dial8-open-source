<!--stratified-action
{
  "created": 1793048316,
  "edges": [
    {
      "dst": "impl-scripts-release-dmg-sh",
      "reason": "recovered by ingest: the script is the entire release-tooling component",
      "type": "accomplished-by"
    },
    {
      "dst": "app-runtime",
      "reason": "reciprocal of app-runtime accomplished-by release-tooling",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "release-tooling",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "impl",
  "status": "drafting",
  "stratum": "components",
  "uid": "n0152",
  "version": 1
}
-->

The shipping pipeline that exists outside the app bundle: one shell script that builds the Release configuration, re-signs the nested Sparkle helpers, signs with the distribution entitlements, builds and signs the DMG, then notarizes and staples it, failing loudly at any step. Its only consumer is a maintainer at a terminal, and it is the thing that makes an installable build possible at all.


What answers that responsibility is the component set below: [[impl-scripts-release-dmg-sh]] — each carries one part of it, and none of them exists for its own sake.
