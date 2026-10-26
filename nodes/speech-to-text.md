<!--stratified-action
{
  "created": 1793048087,
  "edges": [
    {
      "dst": "transcription-adapters",
      "reason": "recovered by ingest: transcription-adapters is one of the component responsibilities speech-to-text exists to coordinate",
      "type": "accomplished-by"
    },
    {
      "dst": "dictation",
      "reason": "reciprocal of dictation accomplished-by speech-to-text",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "speech-to-text",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "unclassified",
  "status": "drafting",
  "stratum": "subsystems",
  "uid": "n0126",
  "version": 1
}
-->

Turns one finished recording into text. It inspects the file, refuses anything too short to hold speech, picks the configured engine, runs it, and returns either a transcript or a typed error the UI can show; model download and readiness live here because an engine that is not ready cannot answer.


What answers that responsibility is the subsystem set below: [[transcription-adapters]] — each carries one part of it, and none of them exists for its own sake.
