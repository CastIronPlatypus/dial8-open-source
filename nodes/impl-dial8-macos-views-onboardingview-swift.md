<!--stratified-action
{
  "created": 1793047507,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-onboardingview-swift",
      "type": "serves"
    },
    {
      "dst": "r-first-run-setup",
      "reason": "recovered by ingest: this file is where the behaviour behind r-first-run-setup is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Views/OnboardingView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-onboardingview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:69871",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0094",
  "version": 1
}
-->

The multi-step first-run wizard. `currentStep` lives in `@AppStorage("currentOnboardingStep")` so a quit mid-setup resumes where the user stopped, and the body switches between [[impl-dial8-macos-views-authentication-signinview-swift|flow]], a model-selection step that drives [[impl-dial8-macos-services-whispermanager-swift|flow]].downloadModel and the `useLocalWhisperModel` flag, a microphone step, an accessibility step, and a hotkey test that persists `fnKeySetupComplete` from [[impl-dial8-macos-services-hotkeymanager-swift|flow]]. Permission checks and prompts go through [[impl-dial8-macos-services-permissionmanager-swift|flow]], and because macOS only applies a new accessibility grant on relaunch the view offers to restart the app. Local subviews (`PermissionRow`, `FeatureRow`, `DownloadProgressView`, `KeyVisualView`, `HandsFreeKeyVisualView`) supply the animations and status rows the steps share.
