<!--stratified-action
{
  "created": 1793048125,
  "edges": [
    {
      "dst": "app-runtime",
      "reason": "recovered by ingest: app-runtime is the subsystem that carries this part of app-foundation",
      "type": "accomplished-by"
    },
    {
      "dst": "r-signed-release",
      "reason": "recovered by ingest: the code under app-foundation is what makes this story true",
      "type": "validated-by"
    },
    {
      "dst": "r-self-update",
      "reason": "recovered by ingest: the code under app-foundation is what makes this story true",
      "type": "validated-by"
    },
    {
      "dst": "r-on-device-privacy",
      "reason": "recovered by ingest: the code under app-foundation is what makes this story true",
      "type": "validated-by"
    },
    {
      "dst": "r-first-run-setup",
      "reason": "recovered by ingest: the code under app-foundation is what makes this story true",
      "type": "validated-by"
    }
  ],
  "is_bead": false,
  "name": "app-foundation",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "unclassified",
  "status": "drafting",
  "stratum": "domains",
  "uid": "n0134",
  "version": 1
}
-->

The app can exist at all: it starts up and wires itself together, remembers settings and history, draws its own icons, and answers whether it is allowed to listen and to type elsewhere.


What answers that responsibility is the domain set below: [[app-runtime]] — each carries one part of it, and none of them exists for its own sake.
