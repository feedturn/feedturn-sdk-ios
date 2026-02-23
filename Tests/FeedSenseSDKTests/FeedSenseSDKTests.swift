import XCTest
@testable import FeedSenseSDK

final class FeedSenseSDKTests: XCTestCase {

    func testConfigDefaultValues() {
        let config = FeedSenseConfig(apiKey: "fs_test_key")
        XCTAssertEqual(config.apiKey, "fs_test_key")
        XCTAssertEqual(config.apiUrl, "https://api.feedsense.io")
        XCTAssertEqual(config.primaryColor, "#6366f1")
        XCTAssertEqual(config.locale, "en")
    }

    func testConfigCustomValues() {
        let config = FeedSenseConfig(
            apiKey: "fs_custom",
            apiUrl: "https://custom.api.com",
            primaryColor: "#ff0000",
            locale: "fr"
        )
        XCTAssertEqual(config.apiUrl, "https://custom.api.com")
        XCTAssertEqual(config.locale, "fr")
    }
}
