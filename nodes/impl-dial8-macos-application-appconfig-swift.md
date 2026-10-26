<!--stratified-action
{
  "created": 1793047485,
  "edges": [
    {
      "dst": "application-shell",
      "reason": "reciprocal of application-shell accomplished-by impl-dial8-macos-application-appconfig-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Application/AppConfig.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-application-appconfig-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:1069",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0002",
  "version": 1
}
-->

The build-time configuration surface everything remote reads: `BACKEND_API_URL`, `API_KEY` and `STT_WEBSOCKET_URL` are all empty strings in this build, which is exactly why [[impl-dial8-macos-services-authenticationmanager-swift]], [[impl-dial8-macos-services-usagemanager-swift]], [[impl-dial8-macos-services-tokenmanager-swift]] and [[impl-dial8-macos-services-stripeservice-swift]] are inert here: their URLs collapse to a bare path or an empty-host `URLComponents`. It also carries the window-dimension constants used by the settings window and an `isDebugMode` computed from the `DEVELOPMENT` compilation condition.
