<!--stratified-action
{
  "created": 1793047503,
  "edges": [
    {
      "dst": "transcription-adapters",
      "reason": "reciprocal of transcription-adapters accomplished-by impl-dial8-macos-services-transcription-needlelibrary-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/Transcription/NeedleLibrary.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-transcription-needlelibrary-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1793038254:3134",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0081",
  "version": 1
}
-->

Raw `dlopen`/`dlsym` bindings to libneedle's three C entry points — `needle_load`, `needle_transcribe`, `needle_last_error` — with signatures taken from the cactus-needle Python ctypes definitions, plus the `NeedleError` taxonomy and its user-facing messages.

`open(at:)` fails loudly and distinctly for a missing dylib, a load failure, or an absent symbol, which is what lets [[impl-dial8-macos-services-transcription-needleengine-swift|flow]] report a diagnosable state instead of a silent no-op. `errorMessage()` reads the thread-local last error after any negative return code, so every failed C call in the engine can quote a reason. There is no unload path: once opened, the handle lives for the process.
