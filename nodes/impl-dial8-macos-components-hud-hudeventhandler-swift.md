<!--stratified-action
{
  "created": 1793047490,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-hud-hudeventhandler-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/HUD/HUDEventHandler.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-hud-hudeventhandler-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:7943",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0022",
  "version": 1
}
-->

Central dispatcher for HUD input: a typed `EventType` (mouse down/drag/up, enter/exit of an area, button click, key press, mode change) is funnelled through `handleEvent`, which routes drags to [[impl-dial8-macos-components-hud-hudwindowstate-swift|flow]], hover and cursor changes to [[impl-dial8-macos-components-hud-hudinteractionstate-swift|flow]], and close/escape to the window. Button-area hits are detected by converting the screen point into window space and testing it against `HUDLayout.buttonArea`, so a click on a control is never stolen by the drag gesture. It also installs a local `keyDown` monitor for Command+Esc and Command+Enter while deliberately letting Command+Space through to Spotlight, and removes that monitor on `invalidate`/`deinit`. The handler is constructed by the HUD window when it is configured with an [[impl-dial8-macos-services-audioservices-audiomanager-swift|flow]].
