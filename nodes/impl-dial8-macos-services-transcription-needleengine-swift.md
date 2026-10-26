<!--stratified-action
{
  "created": 1793047503,
  "edges": [
    {
      "dst": "transcription-adapters",
      "reason": "reciprocal of transcription-adapters accomplished-by impl-dial8-macos-services-transcription-needleengine-swift",
      "type": "serves"
    },
    {
      "dst": "r-on-device-privacy",
      "reason": "recovered by ingest: this file is where the behaviour behind r-on-device-privacy is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Services/Transcription/NeedleEngine.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-transcription-needleengine-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1793038254:5803",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0080",
  "version": 1
}
-->

An alternative on-device engine: it loads `Frameworks/libneedle.dylib` plus the `whistle.cact` weights at init through [[impl-dial8-macos-services-transcription-needlelibrary-swift|flow]], publishes `state` (loading/ready/failed) and keeps the weights `Data` alive for the model's lifetime.

Transcription reads 16 kHz mono samples with [[impl-dial8-macos-services-transcription-wavreader-swift|flow]], slices them into 30 s windows with 5 s overlap via [[impl-dial8-macos-services-transcription-needlechunkmerger-swift|flow]], calls the C `needle_transcribe` symbol per window with an optional language and newline-joined keyword bias, and merges the JSON results back into one string before stripping bracketed noise.

Everything runs on one serial queue because the engine is single-model and not thread-safe; a missing library or weights downgrades `state` to `.failed(reason)` and requests fail with `NeedleError.notReady` rather than crashing.
