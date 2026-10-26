<!--stratified-action
{
  "created": 1793047503,
  "edges": [
    {
      "dst": "transcription-adapters",
      "reason": "reciprocal of transcription-adapters accomplished-by impl-dial8-macos-services-transcription-transcriptionengine-swift",
      "type": "serves"
    },
    {
      "dst": "r-on-device-privacy",
      "reason": "recovered by ingest: this file is where the behaviour behind r-on-device-privacy is implemented",
      "type": "validated-by"
    },
    {
      "dst": "r-engine-choice",
      "reason": "recovered by ingest: this file is where the behaviour behind r-engine-choice is implemented",
      "type": "validated-by"
    },
    {
      "dst": "rm-model-scoped-store",
      "reason": "reciprocal of rm-model-scoped-store accomplished-by impl-dial8-macos-services-transcription-transcriptionengine-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/Transcription/TranscriptionEngine.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-transcription-transcriptionengine-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1793038254:7000",
  "retire_reason": "Adds an async throwing transcribe(audioURL:language:defaults:) that returns TranscriptionOutput only after the engine finishes, wrapping the one callback implementation, so block mode can await transcription instead of racing it.",
  "retired_at": 1793050833,
  "status": "retired",
  "stratum": "implementation",
  "succeeds": "impl-dial8-macos-services-transcription-transcriptionengine-swift@v1",
  "uid": "n0082",
  "version": 2
}
-->

The router that every recording passes through before it becomes text: `TranscriptionEngineRouter.transcribe` inspects the file first, rejects anything shorter than 0.3 s with an empty success, optionally copies the recording to `~/Library/Caches/Dial8/recordings`, and only then dispatches on the engine kind chosen in settings (`whisper` by default, or `needle`).

Inspection is where the ugly failures are caught: an unreadable file reports `unreadableRecording`, and a file with more than 4 KB but zero frames reports `recordingNotFinalized`, which is the signature of an `AVAudioRecorder` that never flushed its header. Whisper routes to [[impl-dial8-macos-services-whispermanager-swift|flow]] and needle to [[impl-dial8-macos-services-transcription-needleengine-swift|flow]], with language support checked before the needle call. It is called by [[impl-dial8-macos-services-audioservices-audioprocessingqueueservi|flow]] and [[impl-dial8-macos-services-audioservices-audiotranscriptionservice]].

It also owns model identity: `TranscriptionModelID` names the four models a text replacement can be checked for by stable keys (`needle`, `whisper/Small`, `whisper/largev3`, `whisper/largev3turbo`), lists them in display order, and resolves the active one from the `transcriptionEngine` and `SelectedWhisperModel` settings, returning nil when Whisper is selected with no size. The Needle keyword list sent with each Needle call is built only from enabled rules in [[impl-dial8-macos-services-textreplacementservice-swift|flow]] that are checked for `needle`.
