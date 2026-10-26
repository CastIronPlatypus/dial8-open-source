<!--stratified-action
{
  "created": 1793047489,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-hud-hudcontrolbutton-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/HUD/HUDControlButton.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-hud-hudcontrolbutton-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:5944",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0021",
  "version": 1
}
-->

The HUD's clickable affordances, styled entirely from [[impl-dial8-macos-components-hud-hudlayout-swift|relates-to]] metrics and hover feedback from [[impl-dial8-macos-components-hud-hudinteractionstate-swift|flow]]. `HUDControlButton` is a gear button that posts an `OpenSettings` notification rather than owning navigation. `HUDBottomButtons` does the transcript work: trash clears accumulated text through [[impl-dial8-macos-services-audioservices-audiomanager-swift|flow]], copy writes `AudioTranscriptionService.shared.accumulatedText` to the pasteboard, and Insert hands that text to [[impl-dial8-macos-services-textinteractionservice-transcriptionres|flow]] before clearing it. Each button pushes and pops the pointing-hand cursor on hover and scales via the interaction state, so the HUD feels responsive without a window-level event monitor.
