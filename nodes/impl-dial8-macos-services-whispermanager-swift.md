<!--stratified-action
{
  "created": 1793047505,
  "edges": [
    {
      "dst": "transcription-adapters",
      "reason": "reciprocal of transcription-adapters accomplished-by impl-dial8-macos-services-whispermanager-swift",
      "type": "serves"
    },
    {
      "dst": "r-model-download",
      "reason": "recovered by ingest: this file is where the behaviour behind r-model-download is implemented",
      "type": "validated-by"
    },
    {
      "dst": "rm-model-scoped-store",
      "reason": "reciprocal of rm-model-scoped-store accomplished-by impl-dial8-macos-services-whispermanager-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/WhisperManager.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-whispermanager-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:34964",
  "status": "drafting",
  "stratum": "implementation",
  "succeeds": "impl-dial8-macos-services-whispermanager-swift@v1",
  "uid": "n0088",
  "version": 2
}
-->

Owns the whisper.cpp model lifecycle: it lists model sizes, downloads them from Hugging Face through a delegate-based `URLSessionDownloadTask` into Application Support/Whisper, preloads the selected model by running the bundled `whisper` executable against a probe file, and exposes `isReady` for callers to gate on.

Transcription itself is a `Process` launch of that executable with `-m`, `-otxt`, `--no-timestamps`, `-t 8`, `-p 1`, `-bs 5`, `-of`, followed by reading the produced `.txt`; all runs are serialized on `processQueue` plus a lock, because the binary and preloaded model cannot be shared concurrently. `transcribe`/`transcribeWithTimestamps` are the CLI-shaped entry points used by [[impl-dial8-macos-services-transcription-transcriptionengine-swift|flow]], and the ready flag propagates into [[impl-dial8-macos-services-audioservices-audiotranscriptionservice]] and [[impl-dial8-macos-services-audioservices-audionotificationservice-|flow]].

Model state is considered stale after a timeout, so callers may see a transient not-ready while `preloadSelectedModel` reruns; download and deletion are surfaced in [[impl-dial8-macos-views-whisper-whispermodelselectionview-swift|flow]] and [[impl-dial8-macos-views-whisper-whispersetupview-swift]]. The selected size is persisted under `SelectedWhisperModel` through the single constant owned by [[impl-dial8-macos-services-transcription-transcriptionengine-swift|flow]], which reads it to name the active model.
