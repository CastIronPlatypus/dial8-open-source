<!--stratified-action
{
  "created": 1793047499,
  "edges": [
    {
      "dst": "system-permissions",
      "reason": "reciprocal of system-permissions accomplished-by impl-dial8-macos-services-permissionmanager-swift",
      "type": "serves"
    },
    {
      "dst": "r-first-run-setup",
      "reason": "recovered by ingest: this file is where the behaviour behind r-first-run-setup is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Services/PermissionManager.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-permissionmanager-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:7180",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0065",
  "version": 1
}
-->

The single gate for the three OS grants dictation depends on: microphone (`AVCaptureDevice`), speech recognition (`SFSpeechRecognizer`) and accessibility (`AXIsProcessTrusted`). Each has a sync check, a prompt-and-report variant, and a fallback that deep-links into the matching Privacy pane of System Settings when the user previously denied.

Callers read it before trusting a feature — [[impl-dial8-macos-services-audioservices-audiopermissionservice-sw|flow]] for capture, [[impl-dial8-macos-services-textinteractionservice-textinsertionser|flow]] for insertion — and the onboarding and setup views use the prompt variants to drive their permission rows. Accessibility is the load-bearing one: without it the [[impl-dial8-macos-services-globalhotkeymanager-swift|flow]] event tap and every insertion strategy degrade, so a false result here means the app looks alive but does nothing.

Checks are cheap but not free, and `requestAccessibilityPermissionWithPrompt` samples the status only 0.5 s after prompting — a slow user response reads as denied until the next check.
