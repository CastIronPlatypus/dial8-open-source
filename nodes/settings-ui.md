<!--stratified-action
{
  "created": 1793048003,
  "edges": [
    {
      "dst": "impl-dial8-macos-views-initializationloadingview-swift",
      "reason": "recovered by ingest: InitializationLoadingView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-authentication-signinview-swift",
      "reason": "recovered by ingest: SignInView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-settings-usageview-swift",
      "reason": "recovered by ingest: UsageView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-settings-appsetupview-swift",
      "reason": "recovered by ingest: AppSetupView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-settings-hotkeysview-swift",
      "reason": "recovered by ingest: HotKeysView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-profileview-swift",
      "reason": "recovered by ingest: ProfileView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-onboardingview-swift",
      "reason": "recovered by ingest: OnboardingView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-settings-transcriptionhistoryview-swift",
      "reason": "recovered by ingest: TranscriptionHistoryView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-whisper-whispersetupview-swift",
      "reason": "recovered by ingest: WhisperSetupView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-settings-supportview-swift",
      "reason": "recovered by ingest: SupportView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-selectedtextview-swift",
      "reason": "recovered by ingest: SelectedTextView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-settings-settingslistview-swift",
      "reason": "recovered by ingest: SettingsListView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-core-contentview-swift",
      "reason": "recovered by ingest: ContentView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-whisper-whispermodelselectionview-swift",
      "reason": "recovered by ingest: WhisperModelSelectionView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-settings-subscriptionbuttonsview-swift",
      "reason": "recovered by ingest: SubscriptionButtonsView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-settings-settingsdetailview-swift",
      "reason": "recovered by ingest: SettingsDetailView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-settings-commonviews-swift",
      "reason": "recovered by ingest: CommonViews.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-settings-unifiedsettingsview-swift",
      "reason": "recovered by ingest: UnifiedSettingsView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-settings-textreplacementsview-swift",
      "reason": "recovered by ingest: TextReplacementsView.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-views-proupgradeoverlay-swift",
      "reason": "recovered by ingest: ProUpgradeOverlay.swift is one of the files that implements settings-ui",
      "type": "accomplished-by"
    },
    {
      "dst": "user-interface",
      "reason": "reciprocal of user-interface accomplished-by settings-ui",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "settings-ui",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "impl",
  "status": "drafting",
  "stratum": "components",
  "uid": "n0120",
  "version": 1
}
-->

Every SwiftUI screen a user can reach: onboarding's permission/model/hotkey wizard, the split-view settings shell with its engine, hotkey, replacement, setup, usage, history, support and profile sections, sign-in, and the overlays for upgrades and loading.


What answers that responsibility is the component set below: [[impl-dial8-macos-views-authentication-signinview-swift]], [[impl-dial8-macos-views-core-contentview-swift]], [[impl-dial8-macos-views-initializationloadingview-swift]], [[impl-dial8-macos-views-onboardingview-swift]], [[impl-dial8-macos-views-profileview-swift]], [[impl-dial8-macos-views-proupgradeoverlay-swift]], [[impl-dial8-macos-views-selectedtextview-swift]], [[impl-dial8-macos-views-settings-appsetupview-swift]], [[impl-dial8-macos-views-settings-commonviews-swift]], [[impl-dial8-macos-views-settings-hotkeysview-swift]], [[impl-dial8-macos-views-settings-settingsdetailview-swift]], [[impl-dial8-macos-views-settings-settingslistview-swift]], [[impl-dial8-macos-views-settings-subscriptionbuttonsview-swift]], [[impl-dial8-macos-views-settings-supportview-swift]], [[impl-dial8-macos-views-settings-textreplacementsview-swift]], [[impl-dial8-macos-views-settings-transcriptionhistoryview-swift]], [[impl-dial8-macos-views-settings-unifiedsettingsview-swift]], [[impl-dial8-macos-views-settings-usageview-swift]], [[impl-dial8-macos-views-whisper-whispermodelselectionview-swift]] and [[impl-dial8-macos-views-whisper-whispersetupview-swift]] — each carries one part of it, and none of them exists for its own sake.
