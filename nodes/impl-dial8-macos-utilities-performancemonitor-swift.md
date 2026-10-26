<!--stratified-action
{
  "created": 1793047506,
  "edges": [
    {
      "dst": "app-support",
      "reason": "reciprocal of app-support accomplished-by impl-dial8-macos-utilities-performancemonitor-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Utilities/PerformanceMonitor.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-utilities-performancemonitor-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:3187",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0090",
  "version": 1
}
-->

Opt-in timing instrumentation: named timers stored in a concurrent queue, `measure`/`measureAsync` wrappers that log durations over a threshold, and a `logMemoryUsage` probe, all writing to `os.log` under subsystem `com.dial8`. Nothing in the recording, transcription or insertion path calls it at HEAD, so it is a debugging aid rather than part of any live flow.
