<!--stratified-action
{
  "created": 1793048125,
  "edges": [
    {
      "dst": "account-services",
      "reason": "recovered by ingest: account-services is the subsystem that carries this part of account-and-plan",
      "type": "accomplished-by"
    },
    {
      "dst": "r-session-persistence",
      "reason": "recovered by ingest: the code under account-and-plan is what makes this story true",
      "type": "validated-by"
    },
    {
      "dst": "r-subscription-management",
      "reason": "recovered by ingest: the code under account-and-plan is what makes this story true",
      "type": "validated-by"
    }
  ],
  "is_bead": false,
  "name": "account-and-plan",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "unclassified",
  "status": "drafting",
  "stratum": "domains",
  "uid": "n0133",
  "version": 1
}
-->

A person has an identity and an entitlement: they sign in, their usage is counted against their plan, and they can manage their subscription. It is optional to dictating and currently dormant in builds without a backend.


What answers that responsibility is the domain set below: [[account-services]] — each carries one part of it, and none of them exists for its own sake.
