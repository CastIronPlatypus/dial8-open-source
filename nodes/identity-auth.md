<!--stratified-action
{
  "created": 1793048002,
  "edges": [
    {
      "dst": "impl-dial8-macos-services-authutils-swift",
      "reason": "recovered by ingest: AuthUtils.swift is one of the files that implements identity-auth",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-tokenmanager-swift",
      "reason": "recovered by ingest: TokenManager.swift is one of the files that implements identity-auth",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-authenticationmanager-swift",
      "reason": "recovered by ingest: AuthenticationManager.swift is one of the files that implements identity-auth",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-keychainwrapper-swift",
      "reason": "recovered by ingest: KeychainWrapper.swift is one of the files that implements identity-auth",
      "type": "accomplished-by"
    },
    {
      "dst": "account-services",
      "reason": "reciprocal of account-services accomplished-by identity-auth",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "identity-auth",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "impl",
  "status": "drafting",
  "stratum": "components",
  "uid": "n0119",
  "version": 1
}
-->

Account identity: Google sign-in through a web authentication session, token exchange, Keychain-backed token storage and refresh, and the auth header helper every account call relies on. All endpoints ride on the empty AppConfig base URL, so the whole component is dormant in this build.


What answers that responsibility is the component set below: [[impl-dial8-macos-services-authenticationmanager-swift]], [[impl-dial8-macos-services-authutils-swift]], [[impl-dial8-macos-services-keychainwrapper-swift]] and [[impl-dial8-macos-services-tokenmanager-swift]] — each carries one part of it, and none of them exists for its own sake.
