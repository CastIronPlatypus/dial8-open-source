<!--stratified-action
{
  "capture_audit": {
    "at": 1793048690,
    "claims": 3,
    "note": "Re-read PLAN C6, C7, C10 and S7, S10, S11: router captures model with engine, fails loud when Whisper has no selected size, returns model with text; all 7 applyReplacements sites in TranscriptionResultHandler including block-mode accumulate/flush receive the pinned model through AudioTranscriptionService, AudioProcessingQueueService and AudioSegmentationService callers; router log line carries model key and fired rules. All captured; tests I1-I3.",
    "reqs": [
      "req-replacements-per-model"
    ]
  },
  "created": 1793048651,
  "disposition": "now",
  "disposition_at": 1793049787,
  "edges": [
    {
      "dst": "req-replacements-per-model",
      "reason": "rules must apply for the model that produced the transcript, not whichever is selected later",
      "type": "validated-by"
    },
    {
      "dst": "rm-model-columns-ui",
      "reason": "per-model checkbox settings depend on this capability",
      "type": "serves"
    }
  ],
  "horizon": "now",
  "in_progress": true,
  "in_progress_claim": {
    "agent": "msr-pinned-pipeline-3055",
    "at": 1793049786,
    "fingerprints": {}
  },
  "is_bead": false,
  "moscow": "must",
  "name": "rm-model-pinned-pipeline",
  "node_type": "capability",
  "priority": "3",
  "promoted_at": 1793049787,
  "source": "docs/model-specific-replacements/PLAN.md",
  "status": "drafting",
  "stratum": "capability",
  "uid": "n0159",
  "version": 1
}
-->

Pin the model at transcription start: TranscriptionEngineRouter captures TranscriptionModelID.current with the engine (fail loud when Whisper has no selected model), returns it with the text, and TranscriptionResultHandler passes it to all 7 applyReplacements call sites including block-mode flush; log model key and fired rules. Plan C6, C7, C10; tests I1-I3.
