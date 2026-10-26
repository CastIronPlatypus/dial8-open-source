<!--stratified-action
{
  "created": 1793047506,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-initializationloadingview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Views/InitializationLoadingView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-initializationloadingview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:1176",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0093",
  "version": 1
}
-->

The placeholder screen shown while [[impl-dial8-macos-application-dial8app-swift]] is still wiring its managers together: a window-background ZStack containing a hand-rolled `ModernLoader` (a 70%-trimmed stroked circle that rotates forever on appear) above the text "Getting everything ready…". It takes no input and owns no state beyond the loader's rotation angle, so it is the cheapest possible thing to show during a cold start that has nothing to display yet.
