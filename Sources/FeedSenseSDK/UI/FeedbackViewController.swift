import UIKit

class FeedbackViewController: UIViewController {
    private let config: FeedSenseConfig
    private let screenshotData: Data?
    private let onSubmit: ([String: Any]) -> Void

    private let titleField = UITextField()
    private let descriptionView = UITextView()
    private let submitButton = UIButton(type: .system)

    init(
        config: FeedSenseConfig,
        screenshotData: Data?,
        onSubmit: @escaping ([String: Any]) -> Void
    ) {
        self.config = config
        self.screenshotData = screenshotData
        self.onSubmit = onSubmit
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Feedback"
        view.backgroundColor = .systemBackground
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .cancel, target: self, action: #selector(dismissSelf)
        )
        setupUI()
    }

    private func setupUI() {
        titleField.placeholder = "Short title"
        titleField.borderStyle = .roundedRect
        titleField.translatesAutoresizingMaskIntoConstraints = false

        descriptionView.layer.borderColor = UIColor.systemGray4.cgColor
        descriptionView.layer.borderWidth = 1
        descriptionView.layer.cornerRadius = 8
        descriptionView.font = .systemFont(ofSize: 15)
        descriptionView.translatesAutoresizingMaskIntoConstraints = false

        submitButton.setTitle("Send Feedback", for: .normal)
        submitButton.backgroundColor = UIColor(named: config.primaryColor) ?? .systemIndigo
        submitButton.setTitleColor(.white, for: .normal)
        submitButton.layer.cornerRadius = 8
        submitButton.addTarget(self, action: #selector(submit), for: .touchUpInside)
        submitButton.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(titleField)
        view.addSubview(descriptionView)
        view.addSubview(submitButton)

        NSLayoutConstraint.activate([
            titleField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            titleField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            titleField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            titleField.heightAnchor.constraint(equalToConstant: 44),

            descriptionView.topAnchor.constraint(equalTo: titleField.bottomAnchor, constant: 12),
            descriptionView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            descriptionView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            descriptionView.heightAnchor.constraint(equalToConstant: 120),

            submitButton.topAnchor.constraint(equalTo: descriptionView.bottomAnchor, constant: 20),
            submitButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            submitButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            submitButton.heightAnchor.constraint(equalToConstant: 50),
        ])
    }

    @objc private func submit() {
        guard let title = titleField.text, !title.isEmpty,
              !descriptionView.text.isEmpty else { return }

        var payload: [String: Any] = [
            "title": title,
            "description": descriptionView.text ?? "",
            "type": "bug",
            "severity": "medium",
        ]

        if let data = screenshotData {
            payload["screenshotDataUrl"] = "data:image/jpeg;base64,\(data.base64EncodedString())"
        }

        onSubmit(payload)
        dismiss(animated: true)
    }

    @objc private func dismissSelf() {
        dismiss(animated: true)
    }
}
