<!--stratified-action
{
  "accept": "Unit test T6 and integration tests I1-I3 pass: rules apply only under their checked models, pinned at transcription start.",
  "created": 1793048626,
  "edges": [],
  "is_bead": false,
  "kind": "functional",
  "name": "req-replacements-per-model",
  "node_type": "requirement",
  "status": "drafting",
  "stratum": "intent",
  "uid": "n0153",
  "version": 1
}
-->

Each text replacement is enabled independently for each transcription model (Needle, Whisper Small, Whisper Large V3, Whisper Large V3 Turbo), and only rules enabled for the model that produced a transcript are applied to it (Jeff, 2026-10-26: D1, D3).
