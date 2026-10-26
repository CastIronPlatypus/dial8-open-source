<!--stratified-action
{
  "created": 1793047491,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-hud-hudwindowstate-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/HUD/HUDWindowState.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-hud-hudwindowstate-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:6968",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0027",
  "version": 1
}
-->

Position and drag state for the HUD window: it restores a frame from the `HUDWindowFrame` defaults key or falls back to a top-right placement computed by its `HUDPosition` enum, then keeps that frame in sync through mouse-down/drag/up handling. Drags move the window by the delta from the initial grab point, and `constrainFrame` guarantees at least 40 points stay on screen horizontally while allowing vertical freedom; the constrained frame is persisted after every move. It also listens for `didChangeScreenParametersNotification` and re-clamps the window when displays change, so unplugging a monitor cannot strand the HUD off-screen. Hit testing and cursor feedback for these drags reach it through [[impl-dial8-macos-components-hud-hudeventhandler-swift|flow]], and it reads its dimensions from `HUDLayout`.
