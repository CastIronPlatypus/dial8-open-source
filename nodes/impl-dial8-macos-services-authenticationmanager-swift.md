<!--stratified-action
{
  "created": 1793047498,
  "edges": [
    {
      "dst": "identity-auth",
      "reason": "reciprocal of identity-auth accomplished-by impl-dial8-macos-services-authenticationmanager-swift",
      "type": "serves"
    },
    {
      "dst": "r-session-persistence",
      "reason": "recovered by ingest: this file is where the behaviour behind r-session-persistence is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AuthenticationManager.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-authenticationmanager-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:19217",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0059",
  "version": 1
}
-->

Drives the Google sign-in round trip: it builds `GET {BACKEND_API_URL}/api/v1/auth/google?redirect_uri=com.dial8.oauth:/oauthredirect`, presents it in an `ASWebAuthenticationSession` (with a `WKWebView` fallback path), and accepts the callback carrying `access_token`/`refresh_token`.

On the callback it exchanges the code at `/api/v1/login/google`, hands the pair to [[impl-dial8-macos-services-tokenmanager-swift|flow]], stores the user id in the Keychain via [[impl-dial8-macos-services-authutils-swift|flow]], fetches `/api/v1/users/{id}`, and publishes `isAuthenticated`, `userProfile` and `accountStatus` for [[impl-dial8-macos-views-profileview-swift]] and [[impl-dial8-macos-services-usagemanager-swift|flow]]. `signOut` deletes the keychain entries and the cached profile and forces onboarding complete.

`AppConfig.BACKEND_API_URL` is empty in this open-source configuration, so every URL collapses to a relative path and sign-in cannot complete without a real backend; the profile and status caches in `UserDefaults` are what the UI shows until then.
