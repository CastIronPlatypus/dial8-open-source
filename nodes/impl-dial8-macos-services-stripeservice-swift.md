<!--stratified-action
{
  "created": 1793047499,
  "edges": [
    {
      "dst": "account-billing",
      "reason": "reciprocal of account-billing accomplished-by impl-dial8-macos-services-stripeservice-swift",
      "type": "serves"
    },
    {
      "dst": "r-subscription-management",
      "reason": "recovered by ingest: this file is where the behaviour behind r-subscription-management is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Services/StripeService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-stripeservice-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:6194",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0066",
  "version": 1
}
-->

A thin backend client for billing: `createCheckoutSession` and `createPortalSession` are meant to exchange an authenticated request for a Stripe URL that the app then opens, while `updateSubscriptionStatus` posts a status and adopts the returned `AccountStatus`.

The shipped code is incomplete — checkout and status build `URLComponents` with empty `host`/`path`, so they throw `StripeError.invalidURL` before any request, and only the portal path uses a real `{BACKEND_API_URL}` route. Auth headers come from [[impl-dial8-macos-services-authutils-swift|flow]], and a successful status update lands in [[impl-dial8-macos-services-authenticationmanager-swift|flow]]'s `accountStatus`. UI entry points are [[impl-dial8-macos-views-settings-subscriptionbuttonsview-swift]] and [[impl-dial8-macos-views-proupgradeoverlay-swift]].
