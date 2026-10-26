<!--stratified-action
{
  "created": 1793047505,
  "edges": [
    {
      "dst": "app-support",
      "reason": "reciprocal of app-support accomplished-by impl-dial8-macos-services-windowmanager-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/WindowManager.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-windowmanager-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:421",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0089",
  "version": 1
}
-->

An empty `@MainActor` `ObservableObject` that exists only to be injected: it declares no windows, no state and no methods, and its initializer says so outright.

It survives because it is threaded through the app's dependency graph — [[impl-dial8-macos-application-dial8app-swift|flow]] constructs it and hands it to [[impl-dial8-macos-services-globalhotkeymanager-swift|flow]] — where it marks the main-actor boundary of window work rather than doing any. Real window ownership lives with [[impl-dial8-macos-controllers-statusbarcontroller-swift]] and the HUD controllers, which is where a reader should go for window behaviour.
