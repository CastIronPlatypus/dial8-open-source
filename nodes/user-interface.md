<!--stratified-action
{
  "created": 1793048088,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "recovered by ingest: hud-feedback is one of the component responsibilities user-interface exists to coordinate",
      "type": "accomplished-by"
    },
    {
      "dst": "settings-ui",
      "reason": "recovered by ingest: settings-ui is one of the component responsibilities user-interface exists to coordinate",
      "type": "accomplished-by"
    },
    {
      "dst": "window-control",
      "reason": "recovered by ingest: window-control is one of the component responsibilities user-interface exists to coordinate",
      "type": "accomplished-by"
    },
    {
      "dst": "controlling-the-app",
      "reason": "reciprocal of controlling-the-app accomplished-by user-interface",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "user-interface",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "unclassified",
  "status": "drafting",
  "stratum": "subsystems",
  "uid": "n0128",
  "version": 1
}
-->

Everything the user sees and touches: the floating HUD that reports and controls recording, the settings and onboarding screens that configure the pipeline, and the AppKit windows (menu-bar item, settings window, non-activating overlay) that host them.


What answers that responsibility is the subsystem set below: [[hud-feedback]], [[settings-ui]] and [[window-control]] — each carries one part of it, and none of them exists for its own sake.
