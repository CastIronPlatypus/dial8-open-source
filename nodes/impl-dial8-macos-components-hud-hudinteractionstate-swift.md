<!--stratified-action
{
  "created": 1793047490,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-hud-hudinteractionstate-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/HUD/HUDInteractionState.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-hud-hudinteractionstate-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:4453",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0023",
  "version": 1
}
-->

Hover bookkeeping for the HUD: one flag per interactive area (mode button, clear, copy, and a single window-level flag shared by drag/icon/text areas) plus `activeInteractionArea`, all mutated inside animations timed by [[impl-dial8-macos-components-hud-hudlayout-swift|relates-to]]'s `buttonHover` constant. `handleMouseEnter`/`handleMouseExit` set and clear the flags, and `resetStates` drops everything at once when the pointer leaves the window. Callers do not hard-code effects: `opacity(for:)` returns 0.1–0.2, `scale(for:)` 1.05–1.1, and `cursor(for:)` the pointing hand or open hand per area, so button styling stays consistent across the HUD. It is driven by [[impl-dial8-macos-components-hud-hudeventhandler-swift|flow]] and read by the control buttons.
