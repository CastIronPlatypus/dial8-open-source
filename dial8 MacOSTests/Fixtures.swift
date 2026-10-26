import Foundation
import XCTest

/// Loads the real fixtures bundled into the test bundle and builds isolated `UserDefaults` suites. Fails loudly when a fixture or suite is missing.
enum Fixtures {
    private final class BundleToken {}

    static var bundle: Bundle { Bundle(for: BundleToken.self) }

    /// URL of a bundled fixture, e.g. `url("v1-replacements.json")`.
    static func url(_ name: String, file: StaticString = #filePath, line: UInt = #line) throws -> URL {
        let base = (name as NSString).deletingPathExtension
        let ext = (name as NSString).pathExtension
        let found = bundle.url(forResource: base, withExtension: ext.isEmpty ? nil : ext)
            ?? bundle.url(forResource: base, withExtension: ext.isEmpty ? nil : ext, subdirectory: "Fixtures")
        return try XCTUnwrap(found, "Fixture '\(name)' is not in the test bundle at \(bundle.bundlePath)", file: file, line: line)
    }

    /// Raw bytes of a bundled fixture.
    static func data(_ name: String, file: StaticString = #filePath, line: UInt = #line) throws -> Data {
        try Data(contentsOf: url(name, file: file, line: line))
    }

    /// A fresh, empty `UserDefaults` suite named `dial8.tests.<UUID>`. Pair with `removeSuite(_:)` in `tearDown`.
    static func makeSuite(file: StaticString = #filePath, line: UInt = #line) throws -> (name: String, defaults: UserDefaults) {
        let name = "dial8.tests.\(UUID().uuidString)"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: name), "Could not create UserDefaults suite \(name)", file: file, line: line)
        return (name, defaults)
    }

    /// Deletes every key in the suite.
    static func removeSuite(_ name: String, from defaults: UserDefaults) {
        defaults.removePersistentDomain(forName: name)
    }
}
