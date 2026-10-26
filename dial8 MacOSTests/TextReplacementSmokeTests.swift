import XCTest
@testable import Dial8

final class TextReplacementSmokeTests: XCTestCase {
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

    func testLoadsAllEighteenRealV1RulesFromInjectedSuite() throws {
        let data = try Fixtures.data("v1-replacements.json")
        defaults.set(data, forKey: "textReplacements")

        let service = TextReplacementService(defaults: defaults)

        XCTAssertEqual(service.replacements.count, 18)
        XCTAssertEqual(service.replacements.first?.replacement, "dekspec")
        XCTAssertEqual(service.replacements.first?.triggerTexts, ["dexpec", "dexspec", "dexspek", "deck spec", "DeX spec"])
    }
}
