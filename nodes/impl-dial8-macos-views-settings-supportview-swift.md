<!--stratified-action
{
  "created": 1793047509,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-settings-supportview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Views/Settings/SupportView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-settings-supportview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:8984",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0104",
  "version": 1
}
-->

The support and feedback pane: a "Support & Feedback" header with a gradient Buy-Me-a-Coffee button that opens the project's donation page through `NSWorkspace`, a community/Discord block, and a free-text feedback area the user can copy. It holds only `feedbackText` locally and performs no network work of its own — every outbound action is a plain URL open, which keeps the pane usable when the backend in [[impl-dial8-macos-application-appconfig-swift]] is unconfigured.
