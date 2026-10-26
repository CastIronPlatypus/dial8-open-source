<!--stratified-action
{
  "created": 1793047493,
  "edges": [
    {
      "dst": "app-support",
      "reason": "reciprocal of app-support accomplished-by impl-dial8-macos-extensions-userdefaults-onboarding-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Extensions/UserDefaults+Onboarding.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-extensions-userdefaults-onboarding-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:352",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0037",
  "version": 1
}
-->

Adds two conveniences to `UserDefaults`: a `hasCompletedOnboarding` property wrapping the key of the same name, and a `contains(key:)` probe that reports whether a default was ever written. Together they carry first-run state across launches — [[impl-dial8-macos-application-dial8app-swift|flow]] reads `hasCompletedOnboarding` to decide whether to present onboarding, [[impl-dial8-macos-application-appdelegate-swift]] repeats that check at launch to open setup, [[impl-dial8-macos-services-authenticationmanager-swift]] sets it when a first-time sign-in completes, and [[impl-dial8-macos-views-onboardingview-swift]] clears or sets it as the wizard advances. `contains(key:)` guards one-time defaulting of `streamingModeEnabled` in the app entry point.
