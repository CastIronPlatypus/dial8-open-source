<!--stratified-action
{
  "created": 1793048089,
  "edges": [
    {
      "dst": "identity-auth",
      "reason": "recovered by ingest: identity-auth is one of the component responsibilities account-services exists to coordinate",
      "type": "accomplished-by"
    },
    {
      "dst": "account-billing",
      "reason": "recovered by ingest: account-billing is one of the component responsibilities account-services exists to coordinate",
      "type": "accomplished-by"
    },
    {
      "dst": "account-and-plan",
      "reason": "reciprocal of account-and-plan accomplished-by account-services",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "account-services",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "unclassified",
  "status": "drafting",
  "stratum": "subsystems",
  "uid": "n0129",
  "version": 1
}
-->

Who the user is and what they are entitled to: sign-in, token custody, usage metering and subscription management, exposed to the UI as account state. In this build the whole subsystem is dormant because its backend base URL is empty.


What answers that responsibility is the subsystem set below: [[identity-auth]] and [[account-billing]] — each carries one part of it, and none of them exists for its own sake.
