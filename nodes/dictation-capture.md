<!--stratified-action
{
  "created": 1793048086,
  "edges": [
    {
      "dst": "audio-capture",
      "reason": "recovered by ingest: audio-capture is one of the component responsibilities dictation-capture exists to coordinate",
      "type": "accomplished-by"
    },
    {
      "dst": "hotkey-input",
      "reason": "recovered by ingest: hotkey-input is one of the component responsibilities dictation-capture exists to coordinate",
      "type": "accomplished-by"
    },
    {
      "dst": "dictation",
      "reason": "reciprocal of dictation accomplished-by dictation-capture",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "dictation-capture",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "unclassified",
  "status": "drafting",
  "stratum": "subsystems",
  "uid": "n0125",
  "version": 1
}
-->

Turns a global hotkey gesture into a finalized audio recording: the hotkey layer decides when capture starts and stops and which mode is active, and the audio layer answers with a 16 kHz mono WAV segment, a live level reading and a speech/silence verdict. Everything above it can treat 'the user spoke' as an event rather than a microphone.


What answers that responsibility is the subsystem set below: [[audio-capture]] and [[hotkey-input]] — each carries one part of it, and none of them exists for its own sake.
