import Foundation

struct APIClient {
    private let config: FeedSenseConfig

    init(config: FeedSenseConfig) {
        self.config = config
    }

    func submitFeedback(_ payload: [String: Any]) async throws -> [String: Any] {
        guard let url = URL(string: "\(config.apiUrl)/v1/feedbacks") else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue(config.apiKey, forHTTPHeaderField: "x-api-key")
        request.httpBody = try JSONSerialization.data(withJSONObject: payload)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse,
              (200..<300).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return (try JSONSerialization.jsonObject(with: data) as? [String: Any]) ?? [:]
    }
}
