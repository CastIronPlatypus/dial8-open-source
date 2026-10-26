<!--stratified-action
{
  "created": 1793047510,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-settings-usageview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Views/Settings/UsageView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-settings-usageview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:1069",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0108",
  "version": 1
}
-->

The weekly-usage readout: it observes [[impl-dial8-macos-services-usagemanager-swift|flow]] and prints `currentWeekUsage` as a word count over a deliberately static progress bar, with an "Unlimited words available" caption since the current build does not cap dictation. Nothing here is interactive or persisted — it is a pure projection of the manager's published counters, which are refreshed and reset on the manager's own schedule.
