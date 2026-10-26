import XCTest
@testable import Dial8

/// T1–T8 from docs/model-specific-replacements/PLAN.md. Real `UserDefaults` suites and real fixtures; nothing mocked.
final class ModelScopedStoreTests: XCTestCase {
    private var suiteName: String!
    private var defaults: UserDefaults!

    private let d4: Set<String> = ["whisper/largev3turbo", "whisper/largev3"]

    override func setUpWithError() throws {
        (suiteName, defaults) = try Fixtures.makeSuite()
    }

    override func tearDown() {
        if let suiteName, let defaults {
            Fixtures.removeSuite(suiteName, from: defaults)
        }
        suiteName = nil
        defaults = nil
        super.tearDown()
    }

    // MARK: T1

    func testT1ModelIDKeysRoundTripAndAllIsInDisplayOrder() {
        XCTAssertEqual(TranscriptionModelID.all.map(\.key), ["needle", "whisper/Small", "whisper/largev3", "whisper/largev3turbo"])
        for model in TranscriptionModelID.all {
            XCTAssertEqual(TranscriptionModelID(key: model.key), model)
            XCTAssertFalse(model.displayName.isEmpty)
        }
        XCTAssertNil(TranscriptionModelID(key: "whisper/Base"))
    }

    func testT1CurrentReadsRealDefaultsKeys() {
        defaults.set("needle", forKey: TranscriptionEngineKind.defaultsKey)
        defaults.set("largev3", forKey: TranscriptionModelID.selectedWhisperModelKey)
        XCTAssertEqual(TranscriptionModelID.current(defaults: defaults), .needle)

        defaults.set("whisper", forKey: TranscriptionEngineKind.defaultsKey)
        for (size, key) in [("Small", "whisper/Small"), ("largev3", "whisper/largev3"), ("largev3turbo", "whisper/largev3turbo")] {
            defaults.set(size, forKey: TranscriptionModelID.selectedWhisperModelKey)
            XCTAssertEqual(TranscriptionModelID.current(defaults: defaults)?.key, key)
        }

        defaults.set("", forKey: TranscriptionModelID.selectedWhisperModelKey)
        XCTAssertNil(TranscriptionModelID.current(defaults: defaults))

        defaults.removeObject(forKey: TranscriptionModelID.selectedWhisperModelKey)
        XCTAssertNil(TranscriptionModelID.current(defaults: defaults))

        // Engine never set means Whisper, so the size still decides.
        defaults.removeObject(forKey: TranscriptionEngineKind.defaultsKey)
        defaults.set("Small", forKey: TranscriptionModelID.selectedWhisperModelKey)
        XCTAssertEqual(TranscriptionModelID.current(defaults: defaults), .whisperSmall)
    }

    // MARK: T2

    func testT2RealV1RulesDecodeAsLegacy() throws {
        let rules = try JSONDecoder().decode([TextReplacement].self, from: Fixtures.data("v1-replacements.json"))
        XCTAssertEqual(rules.count, 18)
        XCTAssertTrue(rules.allSatisfy { $0.models == nil })
    }

    // MARK: T3

    func testT3MigrationSetsD4BacksUpAndIsIdempotent() throws {
        let original = try Fixtures.data("v1-replacements.json")
        defaults.set(original, forKey: "textReplacements")

        let service = TextReplacementService(defaults: defaults)

        XCTAssertEqual(service.replacements.count, 18)
        XCTAssertTrue(service.replacements.allSatisfy { $0.models == d4 })
        XCTAssertEqual(defaults.data(forKey: "textReplacements.v1.backup"), original)
        XCTAssertEqual(defaults.integer(forKey: "textReplacementsSchemaVersion"), 2)

        let stored = try XCTUnwrap(defaults.data(forKey: "textReplacements"))
        let reloaded = try JSONDecoder().decode([TextReplacement].self, from: stored)
        XCTAssertTrue(reloaded.allSatisfy { $0.models == d4 })

        let again = TextReplacementService(defaults: defaults)
        XCTAssertEqual(defaults.data(forKey: "textReplacements"), stored)
        XCTAssertEqual(defaults.data(forKey: "textReplacements.v1.backup"), original)
        XCTAssertEqual(defaults.integer(forKey: "textReplacementsSchemaVersion"), 2)
        XCTAssertEqual(again.replacements.map(\.id), service.replacements.map(\.id))
        XCTAssertTrue(again.replacements.allSatisfy { $0.models == d4 })
    }

    // MARK: T4

    func testT4LegacyShortcutMigratesToTriggerTextsAndModels() throws {
        defaults.set(try Fixtures.data("legacy-shortcut.json"), forKey: "textReplacements")

        let service = TextReplacementService(defaults: defaults)

        XCTAssertEqual(service.replacements.count, 1)
        XCTAssertEqual(service.replacements.first?.triggerTexts, ["brb"])
        XCTAssertEqual(service.replacements.first?.replacement, "be right back")
        XCTAssertEqual(service.replacements.first?.models, d4)
    }

    // MARK: T5

    func testT5CorruptDataIsKeptCopiedAndNotSeeded() throws {
        let corrupt = try Fixtures.data("corrupt.json")
        defaults.set(corrupt, forKey: "textReplacements")

        let service = TextReplacementService(defaults: defaults)

        XCTAssertTrue(service.replacements.isEmpty)
        XCTAssertEqual(defaults.data(forKey: "textReplacements"), corrupt)
        XCTAssertEqual(defaults.data(forKey: "textReplacements.corrupt"), corrupt)
        XCTAssertNotNil(service.loadError)

        // A later write must not overwrite the corrupt original.
        service.addReplacement(TextReplacement(triggerTexts: ["x"], replacement: "y", models: d4))
        XCTAssertEqual(defaults.data(forKey: "textReplacements"), corrupt)
    }

    func testT5AbsentKeySeedsDefaults() {
        let service = TextReplacementService(defaults: defaults)
        XCTAssertFalse(service.replacements.isEmpty)
        XCTAssertNil(service.loadError)
        XCTAssertNil(defaults.data(forKey: "textReplacements.corrupt"))
    }

    // MARK: T6

    func testT6ApplyUsesOnlyRulesCheckedForThatModel() {
        let service = TextReplacementService(defaults: defaults)
        service.replacements.forEach(service.removeReplacement)
        service.setEnabled(true)
        service.addReplacement(TextReplacement(triggerTexts: ["testing"], replacement: "TESTED",
                                               models: ["needle", "whisper/largev3"]))

        XCTAssertEqual(service.applyReplacements(to: "testing 123", for: .needle), "TESTED 123")
        XCTAssertEqual(service.applyReplacements(to: "testing 123", for: .whisperLargeV3), "TESTED 123")
        XCTAssertEqual(service.applyReplacements(to: "testing 123", for: .whisperSmall), "testing 123")
        XCTAssertEqual(service.applyReplacements(to: "testing 123", for: .whisperLargeV3Turbo), "testing 123")
        XCTAssertEqual(service.replacements(for: .needle).count, 1)
        XCTAssertEqual(service.replacements(for: .whisperSmall).count, 0)
    }

    // MARK: T7

    func testT7SetModelPersistsAcrossReload() throws {
        defaults.set(try Fixtures.data("v1-replacements.json"), forKey: "textReplacements")
        let service = TextReplacementService(defaults: defaults)
        let rule = try XCTUnwrap(service.replacements.first)

        service.setModel(.needle, enabled: true, for: rule.id)
        service.setModel(.whisperLargeV3, enabled: false, for: rule.id)

        let reloaded = TextReplacementService(defaults: defaults)
        XCTAssertEqual(reloaded.replacements.first(where: { $0.id == rule.id })?.models, ["needle", "whisper/largev3turbo"])
        XCTAssertEqual(reloaded.replacements.count, 18)
    }

    // MARK: T8

    func testT8NeedleKeywordsUseOnlyNeedleRules() {
        defaults.set(true, forKey: TranscriptionEngineKind.keywordsFromReplacementsKey)
        let service = TextReplacementService(defaults: defaults)
        service.replacements.forEach(service.removeReplacement)
        service.addReplacement(TextReplacement(triggerTexts: ["dexpec"], replacement: "dekspec", models: ["needle"]))
        service.addReplacement(TextReplacement(triggerTexts: ["tektora"], replacement: "Dektora", models: d4))
        service.addReplacement(TextReplacement(triggerTexts: ["thrivilist"], replacement: "Thrivalist", enabled: false, models: ["needle"]))

        XCTAssertEqual(TranscriptionEngineRouter.needleKeywords(service: service, defaults: defaults), ["dekspec"])
    }
}
