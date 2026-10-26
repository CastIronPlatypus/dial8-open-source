<!--stratified-action
{
  "created": 1793047498,
  "edges": [
    {
      "dst": "app-support",
      "reason": "reciprocal of app-support accomplished-by impl-dial8-macos-services-contentmigrationservice-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/ContentMigrationService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-contentmigrationservice-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:5377",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0060",
  "version": 1
}
-->

One-shot storage migration that moves `Application Support/Dial8/Media` to `Dial8/Content`: it detects the old layout only when Media exists and Content does not, so it is idempotent and cannot half-run twice.

For each meeting-note directory it lifts `recordings/` children (`audio_capture_*`, `screen_capture_*`, `mic_capture_*`, `.qma`, `.mp4`) up to the new note root and then deletes the old tree, all with throwing `FileManager` calls. It is invoked at launch from [[impl-dial8-macos-application-appdelegate-swift|flow]] via `performMigrationIfNeeded`, which swallows errors into a log line — a failed move leaves the old Media directory in place to retry next launch, but the partially moved notes are not rolled back.
