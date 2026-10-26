<!--stratified-action
{
  "created": 1793047989,
  "edges": [
    {
      "dst": "impl-dial8-macos-extensions-userdefaults-onboarding-swift",
      "reason": "recovered by ingest: UserDefaults+Onboarding.swift is one of the files that implements app-support",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-transcriptionhistorymanager-swift",
      "reason": "recovered by ingest: TranscriptionHistoryManager.swift is one of the files that implements app-support",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-utilities-performancemonitor-swift",
      "reason": "recovered by ingest: PerformanceMonitor.swift is one of the files that implements app-support",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-contentmigrationservice-swift",
      "reason": "recovered by ingest: ContentMigrationService.swift is one of the files that implements app-support",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-textreplacementservice-swift",
      "reason": "recovered by ingest: TextReplacementService.swift is one of the files that implements app-support",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-extensions-toolbaridentifiers-swift",
      "reason": "recovered by ingest: ToolbarIdentifiers.swift is one of the files that implements app-support",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-windowmanager-swift",
      "reason": "recovered by ingest: WindowManager.swift is one of the files that implements app-support",
      "type": "accomplished-by"
    },
    {
      "dst": "app-runtime",
      "reason": "reciprocal of app-runtime accomplished-by app-support",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "app-support",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "impl",
  "status": "drafting",
  "stratum": "components",
  "uid": "n0112",
  "version": 1
}
-->

Cross-cutting support that does not belong to a feature: window coordinator, transcription history store, one-shot content migration, date formatting and small AppKit/SwiftUI extensions, and performance instrumentation nobody currently calls.


What answers that responsibility is the component set below: [[impl-dial8-macos-extensions-toolbaridentifiers-swift]], [[impl-dial8-macos-extensions-userdefaults-onboarding-swift]], [[impl-dial8-macos-services-contentmigrationservice-swift]], [[impl-dial8-macos-services-textreplacementservice-swift]], [[impl-dial8-macos-services-transcriptionhistorymanager-swift]], [[impl-dial8-macos-services-windowmanager-swift]] and [[impl-dial8-macos-utilities-performancemonitor-swift]] — each carries one part of it, and none of them exists for its own sake.
