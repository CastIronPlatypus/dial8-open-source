<!--stratified-action
{
  "created": 1793047504,
  "edges": [
    {
      "dst": "transcription-adapters",
      "reason": "reciprocal of transcription-adapters accomplished-by impl-dial8-macos-services-transcription-transcriptionerrorpresent",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/Transcription/TranscriptionErrorPresenter.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-transcription-transcriptionerrorpresent",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1793038254:2097",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0083",
  "version": 1
}
-->

Makes a failed dictation visible: it beeps, then shows a borderless, mouse-transparent `NSPanel` at the top-centre of the main screen with the error message on a red rounded background, auto-dismissing after eight seconds.

Only one panel exists at a time — a new error cancels the previous dismiss work item and orders the old panel out — so rapid failures replace rather than stack. It is fired from the failure branches of [[impl-dial8-macos-services-audioservices-audioprocessingqueueservi|flow]] and [[impl-dial8-macos-services-audioservices-audiotranscriptionservice]], which is what keeps a missing model or unreadable file from failing silently in the middle of typing.
