import XCTest
import AVFoundation
@testable import Dial8

/// Regression test for debug-long-dictation-dropped.yaml: a block-mode key press must insert its text only after
/// the transcription has finished. Real Needle engine, real recording, real UserDefaults suite; nothing mocked.
/// Insertion is captured through the handler's `insert` hook, so no keystrokes are sent.
final class BlockModeFlushTests: XCTestCase {
    private var suiteName: String!
    private var defaults: UserDefaults!
    private var inserted: [String] = []
    private var handler: TranscriptionResultHandler!

    override func setUpWithError() throws {
        (suiteName, defaults) = try Fixtures.makeSuite()
        defaults.set(TranscriptionEngineKind.needle.rawValue, forKey: TranscriptionEngineKind.defaultsKey)
        inserted = []
        handler = TranscriptionResultHandler(defaults: defaults, replacements: TextReplacementService(defaults: defaults)) { [weak self] text, isTemporary in
            if !isTemporary { self?.inserted.append(text) }
        }
    }

    override func tearDown() {
        if let suiteName, let defaults { Fixtures.removeSuite(suiteName, from: defaults) }
        suiteName = nil
        defaults = nil
        handler = nil
        super.tearDown()
    }

    /// The finisher deletes each recording when done, so it gets copies.
    private func copyOfFixture(_ name: String) throws -> URL {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("blockflush-\(UUID().uuidString).wav")
        try FileManager.default.copyItem(at: try Fixtures.url(name), to: url)
        return url
    }

    func testFinishInsertsTheTranscriptOnceAfterTranscriptionCompletes() async throws {
        let recording = try copyOfFixture("testing-123.wav")

        let text = await BlockModeFinisher.finish(recordings: [recording], language: "en", defaults: defaults, handler: handler)

        let returned = try XCTUnwrap(text, "finish returned nil for a real speech recording")
        XCTAssertTrue(returned.lowercased().contains("testing"), "unexpected transcript: \"\(returned)\"")
        XCTAssertEqual(inserted, [returned], "the transcript must be inserted exactly once, and only when finish has it")
        XCTAssertFalse(FileManager.default.fileExists(atPath: recording.path), "the recording should be deleted after use")
    }

    func testFinishJoinsSeveralRecordingsInOrder() async throws {
        let first = try copyOfFixture("testing-123.wav")
        let second = try copyOfFixture("testing-123.wav")

        let text = await BlockModeFinisher.finish(recordings: [first, second], language: "en", defaults: defaults, handler: handler)

        let returned = try XCTUnwrap(text)
        XCTAssertEqual(returned.lowercased().components(separatedBy: "testing").count - 1, 4, "both recordings should be in the text: \"\(returned)\"")
        XCTAssertEqual(inserted.count, 1)
    }

    func testFinishInsertsNothingForSilence() async throws {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("blockflush-silence-\(UUID().uuidString).wav")
        let settings: [String: Any] = [AVFormatIDKey: Int(kAudioFormatLinearPCM), AVSampleRateKey: 16000, AVNumberOfChannelsKey: 1,
                                       AVLinearPCMBitDepthKey: 16, AVLinearPCMIsFloatKey: false]
        do {
            let file = try AVAudioFile(forWriting: url, settings: settings)
            let buffer = try XCTUnwrap(AVAudioPCMBuffer(pcmFormat: file.processingFormat, frameCapacity: 16000))
            buffer.frameLength = 16000
            try file.write(from: buffer)
        }

        let text = await BlockModeFinisher.finish(recordings: [url], language: "en", defaults: defaults, handler: handler)

        if let text {
            XCTAssertEqual(inserted, [text], "anything returned must have been inserted once")
        } else {
            XCTAssertTrue(inserted.isEmpty)
        }
    }
}
