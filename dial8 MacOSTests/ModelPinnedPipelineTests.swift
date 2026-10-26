import XCTest
@testable import Dial8

/// I1–I3 from docs/model-specific-replacements/PLAN.md. The real Needle engine transcribes the real `testing-123.wav` through `TranscriptionEngineRouter`, with real `UserDefaults` suites; nothing mocked. I3 captures the text `TranscriptionResultHandler` would insert, so no keystrokes are sent.
final class ModelPinnedPipelineTests: XCTestCase {
    private var suiteName: String!
    private var defaults: UserDefaults!

    override func setUpWithError() throws {
        (suiteName, defaults) = try Fixtures.makeSuite()
        defaults.set(TranscriptionEngineKind.needle.rawValue, forKey: TranscriptionEngineKind.defaultsKey)
    }

    override func tearDown() {
        if let suiteName, let defaults {
            Fixtures.removeSuite(suiteName, from: defaults)
        }
        suiteName = nil
        defaults = nil
        super.tearDown()
    }

    /// A service on the test suite holding one rule `testing → TESTED`, checked for `models`.
    private func service(testingRuleFor models: Set<String>) -> TextReplacementService {
        let service = TextReplacementService(defaults: defaults)
        for rule in service.replacements { service.removeReplacement(rule) }
        service.addReplacement(TextReplacement(triggerText: "testing", replacement: "TESTED", models: models))
        service.setEnabled(true)
        return service
    }

    /// Copies the fixture so the router may keep or move it without touching the bundle.
    private func recording() throws -> URL {
        let copy = FileManager.default.temporaryDirectory.appendingPathComponent("testing-123-\(UUID().uuidString).wav")
        try FileManager.default.copyItem(at: Fixtures.url("testing-123.wav"), to: copy)
        addTeardownBlock { try? FileManager.default.removeItem(at: copy) }
        return copy
    }

    /// Runs the real router; `whileRunning` executes right after transcription starts.
    private func transcribe(whileRunning: () -> Void = {}) throws -> TranscriptionOutput {
        let done = expectation(description: "Needle transcription")
        var outcome: Result<TranscriptionOutput, Error>?
        TranscriptionEngineRouter.transcribe(audioURL: try recording(), language: "english", defaults: defaults) { result in
            outcome = result
            done.fulfill()
        }
        whileRunning()
        wait(for: [done], timeout: 120)
        return try XCTUnwrap(outcome).get()
    }

    // MARK: I1

    func testI1RealNeedleRunReturnsNeedleAndOnlyNeedleRulesFire() throws {
        let output = try transcribe()
        XCTAssertEqual(output.model, .needle)
        XCTAssertTrue(output.text.lowercased().contains("testing"), "Needle heard: \(output.text)")

        let needleOnly = service(testingRuleFor: ["needle"]).applyReplacements(to: output.text, for: output.model)
        XCTAssertTrue(needleOnly.contains("TESTED"), needleOnly)
        XCTAssertFalse(needleOnly.lowercased().contains("testing"), needleOnly)

        let smallOnly = service(testingRuleFor: ["whisper/Small"]).applyReplacements(to: output.text, for: output.model)
        XCTAssertEqual(smallOnly, output.text)
    }

    // MARK: I2

    func testI2ModelIsPinnedWhenEngineChangesMidTranscription() throws {
        let output = try transcribe {
            defaults.set(TranscriptionEngineKind.whisper.rawValue, forKey: TranscriptionEngineKind.defaultsKey)
            defaults.set("Small", forKey: TranscriptionModelID.selectedWhisperModelKey)
        }
        XCTAssertEqual(TranscriptionModelID.current(defaults: defaults), .whisperSmall)
        XCTAssertEqual(output.model, .needle)

        let rules = service(testingRuleFor: ["needle"])
        XCTAssertTrue(rules.applyReplacements(to: output.text, for: output.model).contains("TESTED"))
    }

    func testI2RouterFailsLoudWhenNoWhisperModelSelected() throws {
        defaults.set(TranscriptionEngineKind.whisper.rawValue, forKey: TranscriptionEngineKind.defaultsKey)
        defaults.set("", forKey: TranscriptionModelID.selectedWhisperModelKey)
        XCTAssertThrowsError(try transcribe()) { error in
            XCTAssertTrue(error.localizedDescription.contains("no Whisper model selected"), error.localizedDescription)
        }
    }

    // MARK: I3

    func testI3BlockModeFlushAppliesPinnedModelRules() throws {
        let output = try transcribe {
            defaults.set(TranscriptionEngineKind.whisper.rawValue, forKey: TranscriptionEngineKind.defaultsKey)
            defaults.set("Small", forKey: TranscriptionModelID.selectedWhisperModelKey)
        }
        let rules = service(testingRuleFor: ["needle"])
        let inserted = expectation(description: "flushed text reaches insertion")
        var produced: String?
        let handler = TranscriptionResultHandler(defaults: defaults, replacements: rules) { text, isTemporary in
            XCTAssertFalse(isTemporary)
            produced = text
            inserted.fulfill()
        }
        handler.setBlockMode(true)
        handler.handleTranscriptionResult(output.text, model: output.model, recordingStartTime: nil)
        handler.handleTranscriptionResult(output.text, model: output.model, recordingStartTime: nil)
        let accumulated = expectation(description: "both segments accumulated")
        DispatchQueue.global().asyncAfter(deadline: .now() + 0.5) { accumulated.fulfill() }
        wait(for: [accumulated], timeout: 5)
        handler.flushAccumulatedText()
        wait(for: [inserted], timeout: 10)

        let text = try XCTUnwrap(produced)
        XCTAssertTrue(text.contains("TESTED"), text)
        XCTAssertFalse(text.lowercased().contains("testing"), text)
        XCTAssertEqual(text.components(separatedBy: "TESTED").count - 1, 4, text)
    }
}
