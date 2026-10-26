<!--stratified-action
{
  "created": 1793047498,
  "edges": [
    {
      "dst": "hotkey-input",
      "reason": "reciprocal of hotkey-input accomplished-by impl-dial8-macos-services-globalhotkeymanager-swift",
      "type": "serves"
    },
    {
      "dst": "r-dictate-anywhere",
      "reason": "recovered by ingest: this file is where the behaviour behind r-dictate-anywhere is implemented",
      "type": "validated-by"
    },
    {
      "dst": "r-push-to-talk",
      "reason": "recovered by ingest: this file is where the behaviour behind r-push-to-talk is implemented",
      "type": "validated-by"
    },
    {
      "dst": "r-toggle-recording",
      "reason": "recovered by ingest: this file is where the behaviour behind r-toggle-recording is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Services/GlobalHotkeyManager.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-globalhotkeymanager-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:29393",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0061",
  "version": 1
}
-->

Installs a `CGEvent` tap for keyDown, keyUp and flagsChanged and turns a matching modifier combination into recording control. It holds the single source of truth for whether the app is recording or the HUD is visible, so `isRecording`, the private `HUDState` and the lock flag must move together or the next hotkey press misreads the state.

When a [[impl-dial8-macos-models-hotkeyconfiguration-swift|flow]] matches, the action is dispatched to [[impl-dial8-macos-services-audioservices-audiomanager-swift|flow]] (`startRecording`, `stopRecordingAndSendAudio`), and push-to-talk is handled inline on keyDown/keyUp with a 50 ms Fn debounce. Start is delegated with the recording mode set from `RecordingMode`, so [[impl-dial8-macos-services-transcription-transcriptionengine-swift]] downstream knows the intent. It also posts the `showSelectedTextOverlay`/`dismissSelectedTextOverlay` notifications consumed by [[impl-dial8-macos-application-appdelegate-swift|flow]] and owns the event-tap health timer that re-enables a disabled tap.

Failure to create the tap (missing accessibility/input-monitoring permission) leaves global hotkeys dead with only a log line, which is why [[impl-dial8-macos-services-permissionmanager-swift]] is consulted in onboarding before this is trusted.
