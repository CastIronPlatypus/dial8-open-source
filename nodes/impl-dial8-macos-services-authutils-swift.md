<!--stratified-action
{
  "created": 1793047498,
  "edges": [
    {
      "dst": "identity-auth",
      "reason": "reciprocal of identity-auth accomplished-by impl-dial8-macos-services-authutils-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AuthUtils.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-authutils-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:3172",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0058",
  "version": 1
}
-->

Small credential helper shared by the account stack: `addAuthHeader` stamps `Authorization: Bearer` plus `X-API-Key` onto a request after asking [[impl-dial8-macos-services-tokenmanager-swift|flow]] for a valid token, and the save/load/delete trio wraps generic-password Keychain items scoped to a bundled `kSecAttrAccessGroup`.

Because the access group embeds a hard-coded team identifier, items written by a build signed with a different team are invisible — `loadFromKeychain` then silently returns nil and the app behaves as signed out. `saveToKeychain` deletes before adding, so a write is a replace rather than an update, and errors surface as `AuthError.keychainError(OSStatus)`. Callers are [[impl-dial8-macos-services-authenticationmanager-swift|flow]], [[impl-dial8-macos-services-tokenmanager-swift]] and [[impl-dial8-macos-services-stripeservice-swift|flow]].
