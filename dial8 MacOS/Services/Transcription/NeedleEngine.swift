import Foundation

/// Speech-to-text with Cactus Whistle running on the bundled libneedle engine.
/// The engine holds one model per process and is not thread-safe, so every call runs on `queue`.
final class NeedleEngine: ObservableObject {
    static let shared = NeedleEngine()

    static let sampleRate = 16_000
    static let supportedLanguages: Set<String> = ["en", "de", "fr", "es", "it", "nl", "pl"]

    enum State: Equatable {
        case loading
        case ready
        case failed(String)
    }

    @Published private(set) var state: State = .loading

    private let queue = DispatchQueue(label: "com.dial8.needle", qos: .userInitiated)
    private var library: NeedleLibrary?
    private var weights: Data?   // kept alive for the life of the loaded model
    private var output = [CChar](repeating: 0, count: 1 << 18)

    var isReady: Bool { state == .ready }

    private init() {
        queue.async { self.load() }
    }

    private func load() {
        do {
            guard let resources = Bundle.main.resourceURL else { throw NeedleError.libraryMissing("no resource URL") }
            let lib = try NeedleLibrary.open(at: resources.appendingPathComponent("Frameworks/libneedle.dylib"))
            guard let weightsURL = Bundle.main.url(forResource: "whistle", withExtension: "cact") else {
                throw NeedleError.weightsMissing("whistle.cact")
            }
            let data = try Data(contentsOf: weightsURL)
            let code = data.withUnsafeBytes { raw in
                lib.load(raw.baseAddress!.assumingMemoryBound(to: CChar.self), UInt64(data.count))
            }
            guard code >= 0 else { throw NeedleError.weightsLoad(lib.errorMessage()) }
            library = lib
            weights = data
            print("🌵 Needle ready (whistle.cact, \(data.count) bytes)")
            DispatchQueue.main.async { self.state = .ready }
        } catch {
            let message = error.localizedDescription
            print("❌ Needle failed to load: \(message)")
            DispatchQueue.main.async { self.state = .failed(message) }
        }
    }

    /// `language` is a Whistle code or nil for auto-detect; `keywords` bias recognition.
    func transcribe(audioURL: URL, language: String?, keywords: [String],
                    completion: @escaping (Result<String, Error>) -> Void) {
        queue.async {
            let result = Result { try self.transcribeSync(audioURL: audioURL, language: language, keywords: keywords) }
            DispatchQueue.main.async { completion(result) }
        }
    }

    private func transcribeSync(audioURL: URL, language: String?, keywords: [String]) throws -> String {
        guard let lib = library else {
            if case .failed(let reason) = state { throw NeedleError.notReady(reason) }
            throw NeedleError.notReady("the model is still loading")
        }
        let samples = try WAVReader.read16kMono(audioURL)
        let windows = NeedleChunkMerger.windows(sampleCount: samples.count, sampleRate: Self.sampleRate)
        let wantTimes = windows.count > 1
        let keywordText = keywords.isEmpty ? nil : keywords.joined(separator: "\n")
        let started = Date()

        var results: [NeedleChunkMerger.WindowResult] = []
        for window in windows {
            let json = try samples[window.sampleRange].withUnsafeBufferPointer { slice -> [String: Any] in
                let code = output.withUnsafeMutableBufferPointer { out in
                    withOptionalCString(language) { lang in
                        withOptionalCString(keywordText) { kw in
                            lib.transcribe(slice.baseAddress!, Int32(slice.count), lang, kw,
                                           wantTimes ? 1 : 0, out.baseAddress!, Int32(out.count))
                        }
                    }
                }
                guard code >= 0 else { throw NeedleError.transcription(lib.errorMessage()) }
                let text = output.withUnsafeBufferPointer { String(cString: $0.baseAddress!) }
                guard let data = text.data(using: .utf8),
                      let object = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else {
                    throw NeedleError.badOutput(String(text.prefix(200)))
                }
                return object
            }
            let text = (json["text"] as? String ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
            let words = (json["words"] as? [[String: Any]] ?? []).map { entry in
                (word: entry["word"] as? String ?? "",
                 start: (entry["start"] as? NSNumber)?.doubleValue ?? 0,
                 end: (entry["end"] as? NSNumber)?.doubleValue ?? 0)
            }
            results.append(.init(window: window,
                                 tokens: NeedleChunkMerger.tokens(text: text, words: wantTimes ? words : [], window: window)))
        }

        let merged = NeedleChunkMerger.merge(results)
        print("🌵 Needle: \(windows.count) window(s), \(String(format: "%.2f", Date().timeIntervalSince(started))) s → \"\(merged)\"")
        return Self.clean(merged)
    }

    /// Same cleanup WhisperManager applies, so downstream text looks the same.
    private static func clean(_ text: String) -> String {
        text.replacingOccurrences(of: "\\[.*?\\]|\\(.*?\\)|♪.*?♪", with: "", options: .regularExpression)
            .replacingOccurrences(of: "♪", with: "")
            .components(separatedBy: .whitespacesAndNewlines)
            .filter { !$0.isEmpty }
            .joined(separator: " ")
    }
}

private func withOptionalCString<R>(_ string: String?, _ body: (UnsafePointer<CChar>?) -> R) -> R {
    guard let string else { return body(nil) }
    return string.withCString { body($0) }
}
