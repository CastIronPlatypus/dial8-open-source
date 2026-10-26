import Foundation
import AVFoundation

/// Which speech-to-text engine dictation uses. Always read from the `transcriptionEngine` setting.
enum TranscriptionEngineKind: String, CaseIterable, Identifiable {
    case whisper
    case needle

    static let defaultsKey = "transcriptionEngine"
    static let keywordsFromReplacementsKey = "needleKeywordsFromReplacements"
    static let keepRecordingsKey = "debugKeepRecordings"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .whisper: return "Whisper (whisper.cpp)"
        case .needle: return "Needle (Cactus Whistle)"
        }
    }

    /// The engine set in Settings; Whisper when it has never been set.
    static var current: TranscriptionEngineKind { current(defaults: .standard) }

    static func current(defaults: UserDefaults) -> TranscriptionEngineKind {
        defaults.string(forKey: defaultsKey).flatMap(TranscriptionEngineKind.init(rawValue:)) ?? .whisper
    }
}

/// One transcription model a text replacement can be checked for. `key` is stable and is what replacement rules store.
struct TranscriptionModelID: Hashable, Identifiable {
    let key: String

    /// Where `WhisperManager` writes the selected Whisper size (`Small`, `largev3`, `largev3turbo`).
    static let selectedWhisperModelKey = "SelectedWhisperModel"

    static let needle = TranscriptionModelID(key: "needle", displayName: "Needle")
    static let whisperSmall = TranscriptionModelID(key: "whisper/Small", displayName: "Whisper Small")
    static let whisperLargeV3 = TranscriptionModelID(key: "whisper/largev3", displayName: "Whisper Large V3")
    static let whisperLargeV3Turbo = TranscriptionModelID(key: "whisper/largev3turbo", displayName: "Whisper Large V3 Turbo")

    /// Every model, in display order.
    static let all: [TranscriptionModelID] = [.needle, .whisperSmall, .whisperLargeV3, .whisperLargeV3Turbo]

    let displayName: String

    var id: String { key }

    private init(key: String, displayName: String) {
        self.key = key
        self.displayName = displayName
    }

    /// The known model with this key, or nil for an unknown key.
    init?(key: String) {
        guard let model = TranscriptionModelID.all.first(where: { $0.key == key }) else { return nil }
        self = model
    }

    static func == (lhs: TranscriptionModelID, rhs: TranscriptionModelID) -> Bool { lhs.key == rhs.key }
    func hash(into hasher: inout Hasher) { hasher.combine(key) }

    /// The active model, or nil when Whisper is the engine and no size is selected.
    static var current: TranscriptionModelID? { current(defaults: .standard) }

    static func current(defaults: UserDefaults) -> TranscriptionModelID? {
        switch TranscriptionEngineKind.current(defaults: defaults) {
        case .needle:
            return .needle
        case .whisper:
            guard let size = defaults.string(forKey: selectedWhisperModelKey), !size.isEmpty else { return nil }
            guard let model = TranscriptionModelID(key: "whisper/\(size)") else {
                print("❌ TranscriptionModelID: unknown Whisper size '\(size)' in \(selectedWhisperModelKey)")
                return nil
            }
            return model
        }
    }
}

/// A finished transcription and the model pinned when it started; replacements for this text use `model`, never the current setting.
struct TranscriptionOutput {
    let text: String
    let model: TranscriptionModelID
}

enum TranscriptionEngineError: LocalizedError {
    case whisperNotReady
    case noWhisperModelSelected
    case unreadableRecording(String)
    case recordingNotFinalized(String, Int)
    case accumulatedTextWithoutModel(String)

    var errorDescription: String? {
        switch self {
        case .accumulatedTextWithoutModel(let text):
            return "This dictation lost track of which model produced it, so it wasn't typed (this is a bug). Text: \"\(text)\""
        case .whisperNotReady:
            return "The Whisper model isn't downloaded or loaded. Download it in Settings, or switch the engine to Needle."
        case .noWhisperModelSelected:
            return "There is no Whisper model selected. Choose a Whisper model in Settings, or switch the engine to Needle."
        case .unreadableRecording(let reason):
            return "The recording couldn't be read: \(reason)"
        case .recordingNotFinalized(let name, let bytes):
            return "The recording \(name) (\(bytes) bytes) has no audio frames; it was handed over before it finished saving."
        }
    }
}

/// Routes dictation audio to the engine selected in Settings. No automatic fallback between engines.
enum TranscriptionEngineRouter {
    /// Recordings shorter than this hold no dictation; models hallucinate a short phrase on them.
    static let minimumDuration: TimeInterval = 0.3

    /// Pins the engine and model at this moment; `completion` gets the model with the text so later settings changes cannot alter which rules apply.
    /// - Parameter defaults: where the engine, model and debug settings are read. Tests inject a `UserDefaults(suiteName:)` suite.
    static func transcribe(audioURL: URL, language storedLanguage: String, defaults: UserDefaults = .standard,
                           completion: @escaping (Result<TranscriptionOutput, Error>) -> Void) {
        let engine = TranscriptionEngineKind.current(defaults: defaults)
        guard let model = TranscriptionModelID.current(defaults: defaults) else {
            print("❌ Transcription [\(engine.rawValue)] refused: no Whisper model selected (\(TranscriptionModelID.selectedWhisperModelKey) is empty)")
            DispatchQueue.main.async { completion(.failure(TranscriptionEngineError.noWhisperModelSelected)) }
            return
        }
        let duration: TimeInterval
        let frames: Int64
        do {
            (duration, frames) = try inspect(audioURL)
        } catch {
            DispatchQueue.main.async { completion(.failure(error)) }
            return
        }
        let kept = keepRecordingIfEnabled(audioURL, engine: engine, defaults: defaults)
        let report: (Result<String, Error>) -> Void = { result in
            let outcome: String
            switch result {
            case .success(let text): outcome = "\"\(text)\""
            case .failure(let error): outcome = "error: \(error.localizedDescription)"
            }
            print(String(format: "🎧 Transcription [%@ · %@] %.2f s, %lld frames%@ → %@", engine.rawValue, model.key, duration, frames,
                         kept.map { ", kept at \($0.path)" } ?? "", outcome))
            completion(result.map { TranscriptionOutput(text: $0, model: model) })
        }
        guard duration >= minimumDuration else {
            print(String(format: "🎧 Skipping %.2f s recording: shorter than %.1f s", duration, minimumDuration))
            DispatchQueue.main.async { report(.success("")) }
            return
        }
        route(engine: engine, audioURL: audioURL, language: storedLanguage, defaults: defaults, completion: report)
    }

    /// Duration and frame count, throwing when the file is unreadable or was never finalized.
    private static func inspect(_ url: URL) throws -> (TimeInterval, Int64) {
        let bytes = (try? FileManager.default.attributesOfItem(atPath: url.path)[.size] as? Int) ?? 0
        let file: AVAudioFile
        do {
            file = try AVAudioFile(forReading: url)
        } catch {
            throw TranscriptionEngineError.unreadableRecording("\(url.lastPathComponent): \(error.localizedDescription)")
        }
        // AVAudioRecorder reserves a 4 KB header; more bytes than that with 0 frames means sizes were never written.
        if file.length == 0 && bytes > 4096 {
            throw TranscriptionEngineError.recordingNotFinalized(url.lastPathComponent, bytes)
        }
        return (Double(file.length) / file.fileFormat.sampleRate, file.length)
    }

    /// Debug aid: copies each recording to ~/Library/Caches/Dial8/recordings when the setting is on.
    private static func keepRecordingIfEnabled(_ url: URL, engine: TranscriptionEngineKind, defaults: UserDefaults) -> URL? {
        guard defaults.bool(forKey: TranscriptionEngineKind.keepRecordingsKey),
              let caches = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first else { return nil }
        let folder = caches.appendingPathComponent("Dial8/recordings", isDirectory: true)
        let stamp = ISO8601DateFormatter().string(from: Date()).replacingOccurrences(of: ":", with: "-")
        let copy = folder.appendingPathComponent("\(stamp)-\(engine.rawValue).wav")
        do {
            try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
            try FileManager.default.copyItem(at: url, to: copy)
            return copy
        } catch {
            print("❌ Could not keep recording: \(error.localizedDescription)")
            return nil
        }
    }

    private static func route(engine: TranscriptionEngineKind, audioURL: URL, language storedLanguage: String, defaults: UserDefaults,
                              completion: @escaping (Result<String, Error>) -> Void) {
        switch engine {
        case .whisper:
            guard WhisperManager.shared.isReady else {
                DispatchQueue.main.async { completion(.failure(TranscriptionEngineError.whisperNotReady)) }
                return
            }
            WhisperManager.shared.transcribe(audioURL: audioURL, mode: .transcriptionOnly,
                                             targetLanguage: storedLanguage, completion: completion)
        case .needle:
            let language: String?
            switch storedLanguage {
            case "auto": language = nil
            case "english": language = "en"
            case let code where NeedleEngine.supportedLanguages.contains(code): language = code
            default:
                DispatchQueue.main.async { completion(.failure(NeedleError.unsupportedLanguage(storedLanguage))) }
                return
            }
            NeedleEngine.shared.transcribe(audioURL: audioURL, language: language,
                                           keywords: needleKeywords(defaults: defaults), completion: completion)
        }
    }

    /// The "replace with" text of every enabled replacement checked for Needle, when the setting is on.
    static func needleKeywords(service: TextReplacementService = .shared, defaults: UserDefaults = .standard) -> [String] {
        guard defaults.bool(forKey: TranscriptionEngineKind.keywordsFromReplacementsKey) else { return [] }
        var seen = Set<String>()
        return service.replacements(for: .needle)
            .filter(\.enabled)
            .map { $0.replacement.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty && seen.insert($0).inserted }
    }
}

extension TranscriptionEngineRouter {
    /// Returns only after the engine has finished with `audioURL`. The callback version above stays the single
    /// implementation; this wrapper exists so callers can wait for it instead of racing it.
    static func transcribe(audioURL: URL, language: String, defaults: UserDefaults = .standard) async throws -> TranscriptionOutput {
        try await withCheckedThrowingContinuation { continuation in
            transcribe(audioURL: audioURL, language: language, defaults: defaults) { result in
                continuation.resume(with: result)
            }
        }
    }
}
