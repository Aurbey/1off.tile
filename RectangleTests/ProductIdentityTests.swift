import XCTest
@testable import Rectangle

final class ProductIdentityTests: XCTestCase {
    func testBundleKeepsProductAndUpstreamVersionsIndependent() throws {
        let bundle = Bundle.main
        XCTAssertEqual(bundle.bundleIdentifier, "pro.1off.tile.test-host")
        let productVersion = try XCTUnwrap(bundle.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String)
        let upstreamVersion = try XCTUnwrap(bundle.object(forInfoDictionaryKey: "UpstreamVersion") as? String)
        let upstreamCommit = try XCTUnwrap(bundle.object(forInfoDictionaryKey: "UpstreamCommit") as? String)
        let compatibilityBuild = try XCTUnwrap(bundle.object(forInfoDictionaryKey: "RectangleCompatibilityBuild") as? String)
        XCTAssertEqual(productVersion, "0.0.1")
        XCTAssertEqual(bundle.object(forInfoDictionaryKey: "CFBundleVersion") as? String, "1")
        XCTAssertEqual(upstreamVersion, "2.0.6")
        XCTAssertEqual(compatibilityBuild, "113")
        XCTAssertEqual(bundle.object(forInfoDictionaryKey: "LSMultipleInstancesProhibited") as? Bool, true)
        XCTAssertEqual(upstreamCommit.count, 40)
        XCTAssertTrue(upstreamCommit.allSatisfy(\.isHexDigit))
    }
}
