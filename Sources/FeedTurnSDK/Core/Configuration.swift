import Foundation

public struct FeedTurnConfig {
    public let apiKey: String
    public var apiUrl: String
    public var primaryColor: String
    public var locale: String

    public init(
        apiKey: String,
        apiUrl: String = "https://api.feedturn.com",
        primaryColor: String = "#6366f1",
        locale: String = "en"
    ) {
        self.apiKey = apiKey
        self.apiUrl = apiUrl
        self.primaryColor = primaryColor
        self.locale = locale
    }
}
