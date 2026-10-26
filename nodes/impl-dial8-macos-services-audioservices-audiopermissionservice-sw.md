<!--stratified-action
{
  "created": 1793047496,
  "edges": [
    {
      "dst": "audio-capture",
      "reason": "reciprocal of audio-capture accomplished-by impl-dial8-macos-services-audioservices-audiopermissionservice-sw",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AudioServices/AudioPermissionService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-audioservices-audiopermissionservice-sw",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:1213",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0050",
  "version": 1
}
-->

`AudioPermissionService` is a thin, observable projection of [[impl-dial8-macos-services-permissionmanager-swift]]: `checkPermissions()` fills `microphonePermissionGranted` and `accessibilityPermissionGranted` synchronously so settings rows and onboarding steps can render without an async hop. `requestMicrophonePermission` re-publishes the granted flag on the main queue and then calls its completion, which is the signal [[impl-dial8-macos-services-audioservices-audiomanager-swift|flow]] uses to decide whether to build the engine at all. It deliberately exposes no accessibility *request* path — the system prompt for accessibility lives in PermissionManager and the setup views.
