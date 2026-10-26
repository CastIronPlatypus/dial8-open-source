<!--stratified-action
{
  "created": 1793047486,
  "edges": [
    {
      "dst": "application-shell",
      "reason": "reciprocal of application-shell accomplished-by impl-dial8-macos-application-scenedelegate-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Application/SceneDelegate.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-application-scenedelegate-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:812",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0005",
  "version": 1
}
-->

iOS-only scene plumbing, entirely inside `#if os(iOS)`, so on the macOS target the file compiles to nothing. It hosts [[impl-dial8-macos-views-core-contentview-swift]] in a `UIWindowScene` and has a URL-arrival hook for the `com.dial8.oauth` scheme whose OAuth branch is now an empty comment, mirroring the same removal in [[impl-dial8-macos-application-appdelegate-swift]]. It marks an iOS direction the app has not taken rather than live behaviour.
