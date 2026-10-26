<!--stratified-action
{
  "created": 1793047508,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-settings-commonviews-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Views/Settings/CommonViews.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-settings-commonviews-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:1748",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0099",
  "version": 1
}
-->

The small presentation primitives every settings screen reuses: `StatusRow` (label plus green check or red cross), `StatusActionRow` (red warning label with a prominent action button), `TipRow`, and `SettingsToggleRow` for labelled switches. They carry no state and call nothing, which is why [[impl-dial8-macos-views-settings-appsetupview-swift|flow]] and the other panes can compose them freely; their only job is consistent spacing and red/green semantics for "permission missing" versus "permission granted".
