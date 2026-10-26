<!--stratified-action
{
  "created": 1793047511,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-whisper-whispersetupview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Views/Whisper/WhisperSetupView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-whisper-whispersetupview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:3943",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0110",
  "version": 1
}
-->

A deliberately minimal one-model setup card: it takes the first entry of [[impl-dial8-macos-services-whispermanager-swift|flow]].availableModels (the Medium model), shows its description and size, and offers a single Download button that calls `downloadModel(modelSize: "Medium")` with a linear progress readout while the transfer runs. It duplicates a slice of [[impl-dial8-macos-views-whisper-whispermodelselectionview-swift]] in a smaller frame for contexts that only need a first-run download prompt, and surfaces `whisperManager.errorMessage` inline when a download fails.
