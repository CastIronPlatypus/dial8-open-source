<!--stratified-action
{
  "created": 1793047485,
  "edges": [
    {
      "dst": "application-shell",
      "reason": "reciprocal of application-shell accomplished-by impl-dial8-macos-application-appdelegate-swift",
      "type": "serves"
    },
    {
      "dst": "r-self-update",
      "reason": "recovered by ingest: this file is where the behaviour behind r-self-update is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Application/AppDelegate.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-application-appdelegate-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:26120",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0003",
  "version": 1
}
-->

The macOS `NSApplicationDelegate` and the process's only launch hook. `applicationDidFinishLaunching` hides every pre-existing window, switches the policy to `.accessory` (menu-bar app, no Dock icon), registers UserDefaults defaults, kicks [[impl-dial8-macos-services-contentmigrationservice-swift|flow]] and [[impl-dial8-macos-application-featureflags-swift]], and opens [[impl-dial8-macos-views-onboardingview-swift]] in its own `NSWindow` when `hasCompletedOnboarding` is false; it keeps that window alive and releases it as the window delegate. It also owns the selected-text overlay lifecycle by observing `.showSelectedTextOverlay` / `.dismissSelectedTextOverlay` and driving [[impl-dial8-macos-controllers-selectedtextoverlaycontroller-swift|flow]] from the notification payload. The Sparkle `SPUUpdater` delegate is implemented in full — appcast, install and error callbacks — but `initializeSparkleUpdater()` is deliberately commented out at HEAD, so update checks never start; `updater(_:failedToDownloadAppcastFromURL:)` and `checkAppcastContent(url:)` exist only as a diagnostic that re-fetches the feed to log it.
