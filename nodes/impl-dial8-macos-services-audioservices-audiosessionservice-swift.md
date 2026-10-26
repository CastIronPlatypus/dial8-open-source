<!--stratified-action
{
  "created": 1793047497,
  "edges": [
    {
      "dst": "audio-capture",
      "reason": "reciprocal of audio-capture accomplished-by impl-dial8-macos-services-audioservices-audiosessionservice-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/AudioServices/AudioSessionService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-audioservices-audiosessionservice-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:6774",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0055",
  "version": 1
}
-->

`AudioSessionService` is the platform-boundary file: it reads the default input device ID and its CoreAudio name, and on iOS it subscribes to `AVAudioSession.interruptionNotification` so the app knows when something else took the microphone. On macOS it registers an `AudioObjectAddPropertyListenerBlock` on `kAudioHardwarePropertyDefaultInputDevice` and reports an `InputDeviceChange` (old and new ID plus names) only when the ID actually differs, which is what lets [[impl-dial8-macos-services-audioservices-audiomanager-swift|flow]] rebind a live recording and show a device-change notice. Every CoreAudio `OSStatus` is checked and logged rather than thrown, so a machine with no usable input device simply yields `nil` names instead of crashing. The listener is removed in `deinit`, keeping the property-listener registration paired with its teardown.
