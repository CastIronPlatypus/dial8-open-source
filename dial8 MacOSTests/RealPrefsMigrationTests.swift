import XCTest
@testable import Dial8

/// I4 from docs/model-specific-replacements/PLAN.md: Jeff's real exported com.liam.dial8 preferences, loaded into a real suite and migrated. Nothing mocked.
final class RealPrefsMigrationTests: XCTestCase {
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

    func testI4RealPrefsMigrateToLegacyModelsWithBackup() throws {
        let plist = try XCTUnwrap(
            PropertyListSerialization.propertyList(from: try Fixtures.data("v1-prefs.plist"), format: nil) as? [String: Any],
            "v1-prefs.plist is not a dictionary")
        for (key, value) in plist {
            defaults.set(value, forKey: key)
        }
        let original = try XCTUnwrap(defaults.data(forKey: "textReplacements"))
        let originalRules = try XCTUnwrap(JSONSerialization.jsonObject(with: original) as? [[String: Any]])
        XCTAssertEqual(originalRules.count, 18)

        let service = TextReplacementService(defaults: defaults)

        XCTAssertEqual(service.replacements.count, 18)
        for rule in service.replacements {
            XCTAssertEqual(rule.models, TextReplacementService.legacyModels, "rule \(rule.replacement) did not migrate to D4")
        }
        XCTAssertEqual(defaults.data(forKey: "textReplacements.v1.backup"), original)
        XCTAssertEqual(defaults.integer(forKey: "textReplacementsSchemaVersion"), 2)
        XCTAssertEqual(Set(service.replacements.map(\.replacement)), Set(originalRules.compactMap { $0["replacement"] as? String }))

        // Reloading the migrated store changes nothing.
        let reloaded = TextReplacementService(defaults: defaults)
        XCTAssertEqual(reloaded.replacements.map(\.id), service.replacements.map(\.id))
        XCTAssertEqual(reloaded.replacements.map(\.models), service.replacements.map(\.models))
    }
}
