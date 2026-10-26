<!--stratified-action
{
  "created": 1793047990,
  "edges": [
    {
      "dst": "impl-dial8-macos-application-scenedelegate-swift",
      "reason": "recovered by ingest: SceneDelegate.swift is one of the files that implements application-shell",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-application-appdelegate-swift",
      "reason": "recovered by ingest: AppDelegate.swift is one of the files that implements application-shell",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-application-appconfig-swift",
      "reason": "recovered by ingest: AppConfig.swift is one of the files that implements application-shell",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-application-dial8app-swift",
      "reason": "recovered by ingest: Dial8App.swift is one of the files that implements application-shell",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-application-featureflags-swift",
      "reason": "recovered by ingest: FeatureFlags.swift is one of the files that implements application-shell",
      "type": "accomplished-by"
    },
    {
      "dst": "app-runtime",
      "reason": "reciprocal of app-runtime accomplished-by application-shell",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "application-shell",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "impl",
  "status": "drafting",
  "stratum": "components",
  "uid": "n0113",
  "version": 1
}
-->

Launch and composition: the @main app type builds every manager and window, the AppDelegate owns launch policy, onboarding-window and overlay-notification lifecycle, and AppConfig/FeatureFlags carry the build-time switchboard. Crack it open and you find mostly wiring plus two deliberately inert hook points (Sparkle, feature flags).


What answers that responsibility is the component set below: [[impl-dial8-macos-application-appconfig-swift]], [[impl-dial8-macos-application-appdelegate-swift]], [[impl-dial8-macos-application-dial8app-swift]], [[impl-dial8-macos-application-featureflags-swift]] and [[impl-dial8-macos-application-scenedelegate-swift]] — each carries one part of it, and none of them exists for its own sake.
