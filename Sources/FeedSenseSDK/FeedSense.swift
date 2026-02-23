import UIKit

/// Main entry point for the FeedSense iOS SDK.
public class FeedSense {
    private static var shared: FeedSense?

    private let config: FeedSenseConfig
    private let apiClient: APIClient
    private var shakeDetector: ShakeDetector?
    private var isShakeEnabled = false

    private init(config: FeedSenseConfig) {
        self.config = config
        self.apiClient = APIClient(config: config)
    }

    // MARK: - Public API

    /// Initialize the SDK. Call once in AppDelegate or @main.
    public static func initialize(apiKey: String, configure: ((inout FeedSenseConfig) -> Void)? = nil) {
        var config = FeedSenseConfig(apiKey: apiKey)
        configure?(&config)
        shared = FeedSense(config: config)
    }

    /// Enable shake-to-report gesture.
    public static func enableShakeToReport() {
        guard let instance = shared else { return }
        instance.shakeDetector = ShakeDetector {
            DispatchQueue.main.async {
                instance.presentFeedbackUI()
            }
        }
        instance.shakeDetector?.start()
        instance.isShakeEnabled = true
    }

    /// Programmatically open the feedback UI.
    public static func showFeedback() {
        shared?.presentFeedbackUI()
    }

    // MARK: - Internal

    private func presentFeedbackUI() {
        guard let window = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .flatMap({ $0.windows })
            .first(where: { $0.isKeyWindow }) else { return }

        let screenshotData = ScreenshotCapture.capture(window: window)

        let viewController = FeedbackViewController(
            config: config,
            screenshotData: screenshotData
        ) { [weak self] payload in
            Task {
                try? await self?.apiClient.submitFeedback(payload)
            }
        }

        let nav = UINavigationController(rootViewController: viewController)
        nav.modalPresentationStyle = .formSheet
        window.rootViewController?.present(nav, animated: true)
    }
}
