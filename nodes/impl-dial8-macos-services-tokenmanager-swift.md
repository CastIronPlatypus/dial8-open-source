<!--stratified-action
{
  "created": 1793047502,
  "edges": [
    {
      "dst": "identity-auth",
      "reason": "reciprocal of identity-auth accomplished-by impl-dial8-macos-services-tokenmanager-swift",
      "type": "serves"
    },
    {
      "dst": "r-session-persistence",
      "reason": "recovered by ingest: this file is where the behaviour behind r-session-persistence is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Services/TokenManager.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-tokenmanager-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:10350",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0078",
  "version": 1
}
-->

The credential store: keeps the access token, refresh token and both expirations in memory after loading them from the Keychain through [[impl-dial8-macos-services-authutils-swift|flow]], and writes them back on `setTokens`.

`getValidToken` returns the cached access token and refreshes with a five-minute safety margin by POSTing the refresh token to the backend (scheme `https` with an empty host in this configuration, so the request is unusable as shipped) and mapping 401/422 to `AuthError` cases that callers treat as signed-out. A failed refresh clears the Keychain entries and throws, which [[impl-dial8-macos-services-authutils-swift|flow]] and [[impl-dial8-macos-services-usagemanager-swift|flow]] propagate to their callers; [[impl-dial8-macos-services-authenticationmanager-swift|flow]] is the only writer of fresh tokens.
