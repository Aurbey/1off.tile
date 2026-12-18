import XCTest
@testable import Rectangle

final class ProductIdentityTests: XCTestCase {
    func testBundleKeepsProductAndUpstreamVersionsIndependent() throws {
        let bundle = Bundle.main
        XCTAssertEqual(bundle.bundleIdentifier, "pro.1off.noiseoff.tangle.test-host")
        let productVersion = try XCTUnwrap(bundle.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String)
        let upstreamVersion = try XCTUnwrap(bundle.object(forInfoDictionaryKey: "UpstreamVersion") as? String)
        let upstreamCommit = try XCTUnwrap(bundle.object(forInfoDictionaryKey: "UpstreamCommit") as? String)
        let compatibilityBuild = try XCTUnwrap(bundle.object(forInfoDictionaryKey: "RectangleCompatibilityBuild") as? String)
        XCTAssertNotEqual(productVersion, upstreamVersion)
        XCTAssertEqual(upstreamCommit.count, 40)
        XCTAssertTrue(upstreamCommit.allSatisfy(\.isHexDigit))
        XCTAssertGreaterThan(Int(compatibilityBuild) ?? 0, 94)
    }
}
