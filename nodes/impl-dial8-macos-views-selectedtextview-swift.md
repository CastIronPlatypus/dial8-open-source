<!--stratified-action
{
  "created": 1793047507,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-selectedtextview-swift",
      "type": "serves"
    },
    {
      "dst": "r-replace-preview",
      "reason": "recovered by ingest: this file is where the behaviour behind r-replace-preview is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Views/SelectedTextView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-selectedtextview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:3736",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0097",
  "version": 1
}
-->

Renders whatever text is about to be replaced: a rounded panel whose corner radius, padding and spacing all come from `HUDLayout.SelectedTextOverlay` in [[impl-dial8-macos-components-hud-hudlayout-swift]], a bold "Selected Text" header, and a 140-point scrolling body with `.textSelection(.enabled)` so the user can copy it. The view takes an immutable `text` string and only logs on appear; the panel that hosts it is [[impl-dial8-macos-controllers-selectedtextoverlaycontroller-swift|flow]]. The file also keeps a reusable blue `HUDButtonStyle` for other HUD buttons.
