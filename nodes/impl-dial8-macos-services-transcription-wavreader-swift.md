<!--stratified-action
{
  "created": 1793047504,
  "edges": [
    {
      "dst": "transcription-adapters",
      "reason": "reciprocal of transcription-adapters accomplished-by impl-dial8-macos-services-transcription-wavreader-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/Transcription/WAVReader.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-transcription-wavreader-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1793038254:1394",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0084",
  "version": 1
}
-->

Reads a recording into `[Float]` samples in −1…1 using `AVAudioFile` in float32, non-interleaved form, and refuses anything that is not exactly 16 kHz mono instead of resampling.

That refusal is deliberate: Dial8 records at 16 kHz mono, so a mismatch means an upstream bug, and `NeedleError.unsupportedAudio` carries the observed rate and channel count back to the caller. Empty files return an empty array, and allocation failure is reported rather than returning partial audio. Used by [[impl-dial8-macos-services-transcription-needleengine-swift|flow]] as the only audio ingestion path for the needle engine.
