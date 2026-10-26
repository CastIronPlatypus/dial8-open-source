<!--stratified-action
{
  "created": 1793047486,
  "edges": [
    {
      "dst": "application-shell",
      "reason": "reciprocal of application-shell accomplished-by impl-dial8-macos-application-featureflags-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Application/FeatureFlags.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-application-featureflags-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:388",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0004",
  "version": 1
}
-->

The feature-flag seam: it declares the `.featureFlagsChanged` notification name and a `setupDefaults()` method whose body is empty, with no flags defined at HEAD. [[impl-dial8-macos-application-appdelegate-swift]] calls `setupDefaults()` on every launch, so the type is wired but inert — a place to hang future flags rather than live configuration.
