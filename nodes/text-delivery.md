<!--stratified-action
{
  "created": 1793048087,
  "edges": [
    {
      "dst": "text-insertion",
      "reason": "recovered by ingest: text-insertion is one of the component responsibilities text-delivery exists to coordinate",
      "type": "accomplished-by"
    },
    {
      "dst": "dictation",
      "reason": "reciprocal of dictation accomplished-by text-delivery",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "text-delivery",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "unclassified",
  "status": "drafting",
  "stratum": "subsystems",
  "uid": "n0127",
  "version": 1
}
-->

Turns transcribed or accumulated text into characters in whichever app has focus: it formats and repairs the text, applies replacements, then delivers it by the best available route (direct field write, paste, or typed keys) and survives apps that reject the preferred route.


What answers that responsibility is the subsystem set below: [[text-insertion]] — each carries one part of it, and none of them exists for its own sake.
