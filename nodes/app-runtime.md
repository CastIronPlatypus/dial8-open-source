<!--stratified-action
{
  "created": 1793048090,
  "edges": [
    {
      "dst": "application-shell",
      "reason": "recovered by ingest: application-shell is one of the component responsibilities app-runtime exists to coordinate",
      "type": "accomplished-by"
    },
    {
      "dst": "data-models",
      "reason": "recovered by ingest: data-models is one of the component responsibilities app-runtime exists to coordinate",
      "type": "accomplished-by"
    },
    {
      "dst": "app-support",
      "reason": "recovered by ingest: app-support is one of the component responsibilities app-runtime exists to coordinate",
      "type": "accomplished-by"
    },
    {
      "dst": "asset-catalog",
      "reason": "recovered by ingest: asset-catalog is one of the component responsibilities app-runtime exists to coordinate",
      "type": "accomplished-by"
    },
    {
      "dst": "system-permissions",
      "reason": "recovered by ingest: system-permissions is one of the component responsibilities app-runtime exists to coordinate",
      "type": "accomplished-by"
    },
    {
      "dst": "app-foundation",
      "reason": "reciprocal of app-foundation accomplished-by app-runtime",
      "type": "serves"
    },
    {
      "dst": "release-tooling",
      "reason": "recovered by ingest: shipping the runtime is one of the runtime components app-runtime coordinates",
      "type": "accomplished-by"
    }
  ],
  "is_bead": false,
  "name": "app-runtime",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "unclassified",
  "status": "drafting",
  "stratum": "subsystems",
  "uid": "n0130",
  "version": 1
}
-->

The floor the other subsystems stand on: process launch and object graph, persisted value types, permission answers, window and history supporting services, and the image catalogs the UI draws from.


What answers that responsibility is the subsystem set below: [[application-shell]], [[data-models]], [[app-support]], [[asset-catalog]] and [[system-permissions]] — each carries one part of it, and none of them exists for its own sake — including [[release-tooling]], which turns the whole runtime into something installable.
