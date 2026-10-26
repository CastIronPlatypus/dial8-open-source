<!--stratified-action
{
  "created": 1793048006,
  "edges": [
    {
      "dst": "impl-dial8-macos-services-permissionmanager-swift",
      "reason": "recovered by ingest: PermissionManager.swift is one of the files that implements system-permissions",
      "type": "accomplished-by"
    },
    {
      "dst": "app-runtime",
      "reason": "reciprocal of app-runtime accomplished-by system-permissions",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "system-permissions",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "impl",
  "status": "drafting",
  "stratum": "components",
  "uid": "n0121",
  "version": 1
}
-->

The single place that answers whether the app may record and may control other apps, with the prompts and System Settings deep links that follow a refusal.


What answers that responsibility is the component set below: [[impl-dial8-macos-services-permissionmanager-swift]] — each carries one part of it, and none of them exists for its own sake.
