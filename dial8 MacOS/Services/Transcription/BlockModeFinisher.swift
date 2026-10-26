import Foundation

/// Finishes one block-mode key press as a single awaited sequence: transcribe each finalized recording in order,
/// then clean it, apply the pinned model's replacements, and insert it. Every step starts only after the one it
/// depends on has returned, so nothing here can run early or arrive late.
enum BlockModeFinisher {
    /// - Returns: the inserted text, or nil when nothing was transcribed.
    @discardableResult
    static func finish(recordings: [URL], language: String, defaults: UserDefaults = .standard,
                       handler: TranscriptionResultHandler = .shared) async -> String? {
        var segments: [(text: String, model: TranscriptionModelID)] = []
        for recording in recordings {
            defer { try? FileManager.default.removeItem(at: recording) }
            do {
                let output = try await TranscriptionEngineRouter.transcribe(audioURL: recording, language: language, defaults: defaults)
                let text = output.text.trimmingCharacters(in: .whitespacesAndNewlines)
                if !text.isEmpty {
                    segments.append((text: text, model: output.model))
                }
            } catch {
                TranscriptionErrorPresenter.present(error)
            }
        }
        guard !segments.isEmpty else {
            print("📝 Block mode: no speech transcribed in \(recordings.count) recording(s); nothing to insert")
            return nil
        }
        let text = await handler.finishBlock(segments)
        await handler.insertFinal(text)
        print("📝 Block mode: inserted \"\(text)\"")
        return text
    }
}
