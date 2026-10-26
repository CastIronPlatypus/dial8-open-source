<!--stratified-action
{
  "created": 1793047988,
  "edges": [
    {
      "dst": "impl-dial8-macos-services-usagemanager-swift",
      "reason": "recovered by ingest: UsageManager.swift is one of the files that implements account-billing",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-stripeservice-swift",
      "reason": "recovered by ingest: StripeService.swift is one of the files that implements account-billing",
      "type": "accomplished-by"
    },
    {
      "dst": "account-services",
      "reason": "reciprocal of account-services accomplished-by account-billing",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "account-billing",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "impl",
  "status": "drafting",
  "stratum": "components",
  "uid": "n0111",
  "version": 1
}
-->

Usage accounting and subscription self-service: local word counts synchronized to the backend, weekly resets, account-status mirroring, and Stripe checkout/portal entry points (the checkout path currently builds an empty-host URL and throws).


What answers that responsibility is the component set below: [[impl-dial8-macos-services-stripeservice-swift]] and [[impl-dial8-macos-services-usagemanager-swift]] — each carries one part of it, and none of them exists for its own sake.
