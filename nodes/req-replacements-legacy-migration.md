<!--stratified-action
{
  "accept": "Unit tests T2-T5 and integration test I4 pass against Jeff's real exported rules.",
  "created": 1793048628,
  "edges": [],
  "is_bead": false,
  "kind": "invariant",
  "name": "req-replacements-legacy-migration",
  "node_type": "requirement",
  "status": "drafting",
  "stratum": "intent",
  "uid": "n0155",
  "version": 1
}
-->

Existing replacements saved without a model are never lost; on first load they migrate to enabled for Whisper Large V3 Turbo and Whisper Large V3, with the original bytes backed up, and corrupt data is never overwritten (Jeff, 2026-10-26: D4; fail-loud rule).
