<!--stratified-action
{
  "created": 1793047495,
  "edges": [
    {
      "dst": "audio-capture",
      "reason": "reciprocal of audio-capture accomplished-by impl-dial8-macos-services-audioservices-audionotificationservice-",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AudioServices/AudioNotificationService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-audioservices-audionotificationservice-",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:3226",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0049",
  "version": 1
}
-->

`AudioNotificationService` centralises the `UserDefaults` and notification traffic that used to be scattered through the audio layer. It mirrors [[impl-dial8-macos-services-whispermanager-swift]]'s `isReady` publisher into `whisperModelIsReady`, forces `useLocalWhisperModel` to true on construction, and starts or stops Whisper setup when that key changes, reporting through `onUseLocalWhisperModelChanged`. A `SelectedLanguageChanged` notification is re-emitted as `onLanguageChanged`, and `bindWhisperModelReadyState(to:)` lets a caller wire the publisher into its own `@Published` property. Observers and any Combine subscriptions are removed in `deinit`.
