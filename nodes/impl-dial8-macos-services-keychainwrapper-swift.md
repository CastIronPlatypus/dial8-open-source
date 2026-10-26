<!--stratified-action
{
  "created": 1793047499,
  "edges": [
    {
      "dst": "identity-auth",
      "reason": "reciprocal of identity-auth accomplished-by impl-dial8-macos-services-keychainwrapper-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/KeychainWrapper.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-keychainwrapper-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:1318",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0064",
  "version": 1
}
-->

A minimal `SecItem` wrapper (`set`, `string(forKey:)`, `removeObject`) over generic-password items keyed only by account name, with no service or access group and every `OSStatus` discarded.

That silence is the defining behaviour: a write that fails is indistinguishable from one that succeeded, and `string(forKey:)` returns nil on any error. Nothing in the audited paths uses it — credential storage goes through [[impl-dial8-macos-services-authutils-swift|flow]] — so it stands as a parallel, unowned secret path that a future caller could reach for by mistake.
