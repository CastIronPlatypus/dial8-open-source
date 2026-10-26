<!--stratified-action
{
  "created": 1793048124,
  "edges": [
    {
      "dst": "user-interface",
      "reason": "recovered by ingest: user-interface is the subsystem that carries this part of controlling-the-app",
      "type": "accomplished-by"
    },
    {
      "dst": "r-hud-control",
      "reason": "recovered by ingest: the code under controlling-the-app is what makes this story true",
      "type": "validated-by"
    },
    {
      "dst": "r-replace-preview",
      "reason": "recovered by ingest: the code under controlling-the-app is what makes this story true",
      "type": "validated-by"
    },
    {
      "dst": "r-first-run-setup",
      "reason": "recovered by ingest: the code under controlling-the-app is what makes this story true",
      "type": "validated-by"
    },
    {
      "dst": "r-model-download",
      "reason": "recovered by ingest: the code under controlling-the-app is what makes this story true",
      "type": "validated-by"
    },
    {
      "dst": "r-history-browse",
      "reason": "recovered by ingest: the code under controlling-the-app is what makes this story true",
      "type": "validated-by"
    },
    {
      "dst": "r-engine-choice",
      "reason": "recovered by ingest: the code under controlling-the-app is what makes this story true",
      "type": "validated-by"
    }
  ],
  "is_bead": false,
  "name": "controlling-the-app",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "unclassified",
  "status": "drafting",
  "stratum": "domains",
  "uid": "n0132",
  "version": 1
}
-->

A person can see what Dial8 is doing and change how it behaves: watch and stop a recording, grant the permissions it needs, pick an engine or a hotkey, and manage their history. Without this the dictation above works but is uncontrollable.


What answers that responsibility is the domain set below: [[user-interface]] — each carries one part of it, and none of them exists for its own sake.
