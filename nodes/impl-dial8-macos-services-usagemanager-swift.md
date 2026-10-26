<!--stratified-action
{
  "created": 1793047504,
  "edges": [
    {
      "dst": "account-billing",
      "reason": "reciprocal of account-billing accomplished-by impl-dial8-macos-services-usagemanager-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/UsageManager.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-usagemanager-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:8888",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0086",
  "version": 1
}
-->

Tracks the word counter shown in the account UI and reconciles it with the server: local counts live in `UserDefaults` (`weeklyWordUsage`, `lastUsageResetDate`), and `addWords` accumulates until the 500-word threshold triggers a POST to `{BACKEND_API_URL}/api/v1/account/usage/sync` carrying `word_count`.

Server state wins only when higher, so an offline session is not clobbered by a stale account payload; the comparison against both the current and the initial local count is what prevents double-counting on launch. `updateFromAccountStatus` also mirrors account type, unlimited `weeklyLimit` and period start, driven by the `AccountStatusUpdated` notification posted by [[impl-dial8-macos-services-authenticationmanager-swift|flow]].

Because `AppConfig.BACKEND_API_URL` is empty here, sync URLs are unbuildable and local counts simply never leave the machine, which is why [[impl-dial8-macos-views-settings-usageview-swift]] must tolerate a permanently local total.
