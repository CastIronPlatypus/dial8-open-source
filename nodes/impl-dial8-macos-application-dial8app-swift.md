<!--stratified-action
{
  "created": 1793047421,
  "edges": [
    {
      "dst": "application-shell",
      "reason": "reciprocal of application-shell accomplished-by impl-dial8-macos-application-dial8app-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Application/Dial8App.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-application-dial8app-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:10816",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0001",
  "version": 1
}
-->

The SwiftUI `@main` entry point and composition root. It builds the object graph before any window exists — [[impl-dial8-macos-application-appdelegate-swift]] through `NSApplicationDelegateAdaptor`, then [[impl-dial8-macos-services-windowmanager-swift]], [[impl-dial8-macos-controllers-statusbarcontroller-swift]], [[impl-dial8-macos-services-globalhotkeymanager-swift|flow]] and [[impl-dial8-macos-services-audioservices-audiomanager-swift]] — and injects the same instances into the scene tree rather than letting views construct their own. Its `init()` also honours the `simulateFirstLaunch` escape hatch: it wipes UserDefaults, caches, Application Support and the Keychain so onboarding can be re-entered, which is what makes first-run states testable. Initialization is gated on `waitUntilReady()` for [[impl-dial8-macos-services-whispermanager-swift]] and the audio manager, and `isInitialized` only flips afterwards, keeping [[impl-dial8-macos-views-initializationloadingview-swift]] on screen until the model is usable. The body then chooses onboarding or the settings window from `hasCompletedOnboarding`, so a half-configured install never lands on a dead screen.
