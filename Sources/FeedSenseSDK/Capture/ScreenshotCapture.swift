import UIKit

class ScreenshotCapture {
    static func capture(window: UIWindow) -> Data? {
        let renderer = UIGraphicsImageRenderer(bounds: window.bounds)
        let image = renderer.image { ctx in
            maskSensitiveFields(in: window, context: ctx.cgContext)
            window.layer.render(in: ctx.cgContext)
        }
        return image.jpegData(compressionQuality: 0.8)
    }

    private static func maskSensitiveFields(in view: UIView, context: CGContext) {
        for subview in view.subviews {
            if let textField = subview as? UITextField, textField.isSecureTextEntry {
                let rect = textField.convert(textField.bounds, to: nil)
                context.setFillColor(UIColor.black.cgColor)
                context.fill(rect)
            }
            maskSensitiveFields(in: subview, context: context)
        }
    }
}
