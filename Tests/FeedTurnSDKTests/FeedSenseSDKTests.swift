import XCTest
@testable import FeedTurnSDK

final class FeedTurnSDKTests: XCTestCase {

    func testConfigDefaultValues() {
        let config = FeedTurnConfig(apiKey: "fs_test_key")
        XCTAssertEqual(config.apiKey, "fs_test_key")
        XCTAssertEqual(config.apiUrl, "https://api.feedturn.com")
        XCTAssertEqual(config.primaryColor, "#6366f1")
        XCTAssertEqual(config.locale, "en")
    }

    func testConfigCustomValues() {
        let config = FeedTurnConfig(
            apiKey: "fs_custom",
            apiUrl: "https://custom.api.com",
            primaryColor: "#ff0000",
            locale: "fr"
        )
        XCTAssertEqual(config.apiUrl, "https://custom.api.com")
        XCTAssertEqual(config.locale, "fr")
    }
}
