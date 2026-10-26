<!--stratified-action
{
  "created": 1793047509,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-settings-subscriptionbuttonsview-swift",
      "type": "serves"
    },
    {
      "dst": "r-subscription-management",
      "reason": "recovered by ingest: this file is where the behaviour behind r-subscription-management is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Views/Settings/SubscriptionButtonsView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-settings-subscriptionbuttonsview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:3472",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0103",
  "version": 1
}
-->

Renders exactly one billing affordance, chosen by [[impl-dial8-macos-services-usagemanager-swift|flow]].accountType: Pro accounts get a "Manage Subscription" button that requests a Stripe portal URL, everyone else gets the gradient "Upgrade to Dial8 Pro" button that starts checkout through [[impl-dial8-macos-services-stripeservice-swift|flow]] and opens the returned URL. The `isProcessingCheckout` flag disables the button while the request is in flight, and a completed upgrade is what raises the celebration in [[impl-dial8-macos-views-proupgradeoverlay-swift|flow]].
