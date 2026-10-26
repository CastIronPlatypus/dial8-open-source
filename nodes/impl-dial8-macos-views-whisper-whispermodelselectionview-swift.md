<!--stratified-action
{
  "created": 1793047511,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-whisper-whispermodelselectionview-swift",
      "type": "serves"
    },
    {
      "dst": "r-engine-choice",
      "reason": "recovered by ingest: this file is where the behaviour behind r-engine-choice is implemented",
      "type": "validated-by"
    }
  ],
  "impl_path": "dial8 MacOS/Views/Whisper/WhisperModelSelectionView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-whisper-whispermodelselectionview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1793038254:30866",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0109",
  "version": 1
}
-->

The Model Settings section and the app's densest configuration surface: it picks the transcription engine between `whisper` and `needle` through [[impl-dial8-macos-services-transcription-transcriptionengine-swift]], lists [[impl-dial8-macos-services-whispermanager-swift|flow]] models with download progress, delete and selection, and shows [[impl-dial8-macos-services-transcription-needleengine-swift|flow]]'s loading/ready/failed status plus its keyword-from-replacements and keep-recordings switches. Language, tone, cleaning, auto-punctuation and pause-detection threshold are all `@AppStorage` values, and the language list narrows to Needle's supported set when that engine is chosen. It also exposes the engine-independent toggles consumed downstream by the transcription and insertion pipeline.
