<!--stratified-action
{
  "created": 1793047488,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-common-dateformatters-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/Common/DateFormatters.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-common-dateformatters-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:2433",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0013",
  "version": 1
}
-->

Four pure, stateless formatting helpers used to render history and playback labels: `relativeDateString` collapses today/yesterday to words and otherwise uses a medium `DateFormatter`; `relativeDateTimeString` prefers a full-style `RelativeDateTimeFormatter` for anything under a week and falls back to an exact date with time; `formatDuration` renders hours/minutes via `DateComponentsFormatter`; and `formatTimestamp` turns a recording-relative offset into `MM:SS`, clamping negatives to zero and returning `0:00` when no start time is known. The struct holds no state and depends only on Foundation, so it is trivially testable. It currently has no call sites in the app — transcription history formats its own timestamps — making it a utility waiting on a consumer.
