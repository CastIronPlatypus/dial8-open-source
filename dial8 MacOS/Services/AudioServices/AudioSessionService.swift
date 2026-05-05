import Foundation
import AVFoundation
import Cocoa
import CoreAudio

struct InputDeviceChange {
    let oldDeviceID: AudioDeviceID
    let newDeviceID: AudioDeviceID
    let oldDeviceName: String?
    let newDeviceName: String?
}

class AudioSessionService {
    // Callback closures
    var onSessionInterruption: ((Bool) -> Void)?
    var onDefaultInputDeviceChanged: ((InputDeviceChange) -> Void)?

    private let listenerQueue = DispatchQueue(label: "com.dial8.audioSession.defaultInputListener")
    private var isListeningForDefaultInputChanges = false
    private var currentInputDeviceID: AudioDeviceID?
    #if os(macOS)
    private lazy var defaultInputListenerBlock: AudioObjectPropertyListenerBlock = { [weak self] _, _ in
        self?.handleDefaultInputDeviceChanged()
    }
    #endif
    
    init() {
        currentInputDeviceID = getDefaultInputDeviceID()
        setupAudioSessionNotifications()
    }
    
    // MARK: - Notification Setup
    
    func setupAudioSessionNotifications() {
        #if os(iOS)
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleAudioSessionInterruption),
            name: AVAudioSession.interruptionNotification,
            object: nil
        )
        #endif

        #if os(macOS)
        registerDefaultInputDeviceListener()
        #endif
    }
    
    // MARK: - Notification Handlers
    
    @objc func handleAudioSessionInterruption(notification: Notification) {
        #if os(iOS)
        guard let userInfo = notification.userInfo,
              let typeValue = userInfo[AVAudioSessionInterruptionTypeKey] as? UInt,
              let type = AVAudioSession.InterruptionType(rawValue: typeValue) else {
            return
        }

        if type == .began {
            print("Audio session interruption began")
            onSessionInterruption?(true)
        } else if type == .ended {
            print("Audio session interruption ended")
            onSessionInterruption?(false)
        }
        #endif
    }

    // MARK: - Device Name Detection

    func getCurrentInputDeviceID() -> AudioDeviceID? {
        #if os(macOS)
        return getDefaultInputDeviceID()
        #else
        return nil
        #endif
    }
    
    func getCurrentInputDeviceName() -> String? {
        #if os(macOS)
        guard let deviceID = getDefaultInputDeviceID() else {
            return nil
        }
        return getDeviceName(for: deviceID)
        #else
        // iOS implementation would use AVAudioSession
        return AVAudioSession.sharedInstance().currentRoute.inputs.first?.portName
        #endif
    }

    private func getDefaultInputDeviceID() -> AudioDeviceID? {
        var deviceID = AudioDeviceID(0)
        var propertyAddress = AudioObjectPropertyAddress(
            mSelector: kAudioHardwarePropertyDefaultInputDevice,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: kAudioObjectPropertyElementMain
        )
        var dataSize = UInt32(MemoryLayout<AudioDeviceID>.size)
        
        // Get the default input device ID
        let status = AudioObjectGetPropertyData(
            AudioObjectID(kAudioObjectSystemObject),
            &propertyAddress,
            0,
            nil,
            &dataSize,
            &deviceID
        )
        
        guard status == noErr else {
            print("Failed to get default input device ID: \(status)")
            return nil
        }

        return deviceID
    }

    private func getDeviceName(for deviceID: AudioDeviceID) -> String? {
        var propertyAddress = AudioObjectPropertyAddress(
            mSelector: kAudioDevicePropertyDeviceNameCFString,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: kAudioObjectPropertyElementMain
        )
        var deviceName: CFString?
        var dataSize = UInt32(MemoryLayout<CFString?>.size)

        let status = AudioObjectGetPropertyData(
            deviceID,
            &propertyAddress,
            0,
            nil,
            &dataSize,
            &deviceName
        )

        guard status == noErr, let name = deviceName as String? else {
            print("Failed to get device name: \(status)")
            return nil
        }

        return name
    }

    #if os(macOS)
    private func registerDefaultInputDeviceListener() {
        guard !isListeningForDefaultInputChanges else { return }

        var propertyAddress = AudioObjectPropertyAddress(
            mSelector: kAudioHardwarePropertyDefaultInputDevice,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: kAudioObjectPropertyElementMain
        )

        let status = AudioObjectAddPropertyListenerBlock(
            AudioObjectID(kAudioObjectSystemObject),
            &propertyAddress,
            listenerQueue,
            defaultInputListenerBlock
        )

        guard status == noErr else {
            print("Failed to register default input device listener: \(status)")
            return
        }

        isListeningForDefaultInputChanges = true
    }

    private func unregisterDefaultInputDeviceListener() {
        guard isListeningForDefaultInputChanges else { return }

        var propertyAddress = AudioObjectPropertyAddress(
            mSelector: kAudioHardwarePropertyDefaultInputDevice,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: kAudioObjectPropertyElementMain
        )

        let status = AudioObjectRemovePropertyListenerBlock(
            AudioObjectID(kAudioObjectSystemObject),
            &propertyAddress,
            listenerQueue,
            defaultInputListenerBlock
        )

        if status != noErr {
            print("Failed to unregister default input device listener: \(status)")
        }

        isListeningForDefaultInputChanges = false
    }

    private func handleDefaultInputDeviceChanged() {
        guard let newDeviceID = getDefaultInputDeviceID() else { return }

        let oldDeviceID = currentInputDeviceID ?? newDeviceID
        guard oldDeviceID != newDeviceID else { return }

        let change = InputDeviceChange(
            oldDeviceID: oldDeviceID,
            newDeviceID: newDeviceID,
            oldDeviceName: getDeviceName(for: oldDeviceID),
            newDeviceName: getDeviceName(for: newDeviceID)
        )

        currentInputDeviceID = newDeviceID
        print("🎧 Default input device changed: \(change.oldDeviceName ?? "Unknown") -> \(change.newDeviceName ?? "Unknown")")
        onDefaultInputDeviceChanged?(change)
    }
    #endif
    
    // MARK: - Cleanup
    
    deinit {
        NotificationCenter.default.removeObserver(self)
        #if os(macOS)
        unregisterDefaultInputDeviceListener()
        #endif
    }
} 
