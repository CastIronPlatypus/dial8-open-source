<!--stratified-action
{
  "created": 1793047507,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-profileview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Views/ProfileView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-profileview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:25226",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0096",
  "version": 1
}
-->

Defines two surfaces in one file. `ProfileView` is the toolbar avatar: initials derived from [[impl-dial8-macos-services-authenticationmanager-swift|flow]].currentUser, a popover with settings, update-check via the Sparkle updater reached through [[impl-dial8-macos-application-appdelegate-swift|flow]], and sign-out. `SettingsView` below it is the older, single-scroll settings panel (account, app, about, developer sections) that reads [[impl-dial8-macos-services-usagemanager-swift|flow]], drives `launchAtLogin` through `SMAppService`, exposes the dev toggles `devModeEnabled`/`showOnboardingInDevMode`/`simulateFirstLaunch`, and refuses to render at all unless the user is authenticated. Newer navigation lives in [[impl-dial8-macos-views-settings-unifiedsettingsview-swift|flow]], which is what the window actually shows today.
