import XCTest
@testable import Dial8

/// C9: the logic the replacement view uses to turn a checkbox toggle into a model set round-trips through the real service. Real `UserDefaults` suite; nothing mocked.
final class ModelColumnsUITests: XCTestCase {
    private var suiteName: String!
    private var defaults: UserDefaults!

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

    func testColumnTitlesAreInAllOrder() {
        XCTAssertEqual(TranscriptionModelID.all.map(ModelColumns.title(for:)), ["Needle", "Small", "Large V3", "Turbo"])
    }

    func testNewRuleDefaultsToActiveModelOrAll() {
        defaults.set("needle", forKey: TranscriptionEngineKind.defaultsKey)
        XCTAssertEqual(ModelColumns.defaultModels(active: TranscriptionModelID.current(defaults: defaults)), ["needle"])

        defaults.set("whisper", forKey: TranscriptionEngineKind.defaultsKey)
        defaults.set("largev3", forKey: TranscriptionModelID.selectedWhisperModelKey)
        XCTAssertEqual(ModelColumns.defaultModels(active: TranscriptionModelID.current(defaults: defaults)), ["whisper/largev3"])

        defaults.removeObject(forKey: TranscriptionModelID.selectedWhisperModelKey)
        XCTAssertEqual(ModelColumns.defaultModels(active: TranscriptionModelID.current(defaults: defaults)), Set(TranscriptionModelID.all.map(\.key)))
    }

    func testRowToggleRoundTripsThroughService() {
        let service = TextReplacementService(defaults: defaults)
        let rule = TextReplacement(triggerTexts: ["btw"], replacement: "by the way", models: ModelColumns.defaultModels(active: .needle))
        service.addReplacement(rule)

        var expected: Set<String> = ["needle"]
        // Every column is editable whatever the active model is.
        for (model, on) in [(TranscriptionModelID.whisperSmall, true), (.whisperLargeV3Turbo, true), (.needle, false), (.whisperLargeV3, true), (.whisperSmall, false)] {
            service.setModel(model, enabled: on, for: rule.id)
            expected = ModelColumns.toggled(expected, model, on: on)
            XCTAssertEqual(TextReplacementService(defaults: defaults).replacements.first(where: { $0.id == rule.id })?.models, expected)
        }
        XCTAssertEqual(expected, ["whisper/largev3turbo", "whisper/largev3"])
    }

    func testSheetToggleSetRoundTripsThroughUpdate() {
        let service = TextReplacementService(defaults: defaults)
        let rule = TextReplacement(triggerTexts: ["PM"], replacement: "product manager", models: ["needle"])
        service.addReplacement(rule)

        var models = rule.models ?? []
        models = ModelColumns.toggled(models, .whisperSmall, on: true)
        models = ModelColumns.toggled(models, .needle, on: false)
        service.updateReplacement(TextReplacement(id: rule.id, triggerTexts: rule.triggerTexts, replacement: rule.replacement, enabled: rule.enabled, models: models))

        let reloaded = TextReplacementService(defaults: defaults).replacements.first(where: { $0.id == rule.id })
        XCTAssertEqual(reloaded?.models, ["whisper/Small"])
        XCTAssertEqual(reloaded?.triggerTexts, ["PM"])
    }
}
