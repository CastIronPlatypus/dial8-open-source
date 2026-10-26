<!--stratified-action
{
  "created": 1793048123,
  "edges": [
    {
      "dst": "dictation-capture",
      "reason": "recovered by ingest: dictation-capture is the subsystem that carries this part of dictation",
      "type": "accomplished-by"
    },
    {
      "dst": "speech-to-text",
      "reason": "recovered by ingest: speech-to-text is the subsystem that carries this part of dictation",
      "type": "accomplished-by"
    },
    {
      "dst": "text-delivery",
      "reason": "recovered by ingest: text-delivery is the subsystem that carries this part of dictation",
      "type": "accomplished-by"
    },
    {
      "dst": "r-dictate-anywhere",
      "reason": "recovered by ingest: the code under dictation is what makes this story true",
      "type": "validated-by"
    },
    {
      "dst": "r-push-to-talk",
      "reason": "recovered by ingest: the code under dictation is what makes this story true",
      "type": "validated-by"
    },
    {
      "dst": "r-toggle-recording",
      "reason": "recovered by ingest: the code under dictation is what makes this story true",
      "type": "validated-by"
    },
    {
      "dst": "r-on-device-privacy",
      "reason": "recovered by ingest: the code under dictation is what makes this story true",
      "type": "validated-by"
    },
    {
      "dst": "r-engine-choice",
      "reason": "recovered by ingest: the code under dictation is what makes this story true",
      "type": "validated-by"
    },
    {
      "dst": "r-text-polish",
      "reason": "recovered by ingest: the code under dictation is what makes this story true",
      "type": "validated-by"
    },
    {
      "dst": "r-insertion-fallback",
      "reason": "recovered by ingest: the code under dictation is what makes this story true",
      "type": "validated-by"
    }
  ],
  "is_bead": false,
  "name": "dictation",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "unclassified",
  "status": "drafting",
  "stratum": "domains",
  "uid": "n0131",
  "version": 1
}
-->

A person speaks and text appears where they are typing: listen when asked, write down what was said, and put it at the cursor in whatever app has focus. This is the capability the product exists for; the three subsystems below it are its listening, its writing-down and its delivery.


What answers that responsibility is the domain set below: [[dictation-capture]], [[speech-to-text]] and [[text-delivery]] — each carries one part of it, and none of them exists for its own sake.
