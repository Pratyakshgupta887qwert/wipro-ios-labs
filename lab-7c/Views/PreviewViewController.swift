import UIKit

class PreviewViewController: UIViewController {

    private let preferences: CoursePreferences

    init(preferences: CoursePreferences) {
        self.preferences = preferences
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        return nil
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        print("Preview: viewDidLoad")

        title = "Preferences Preview"
        view.backgroundColor = .systemBackground

        let summaryLabel = UILabel()
        summaryLabel.numberOfLines = 0
        summaryLabel.font = .systemFont(ofSize: 18)
        summaryLabel.translatesAutoresizingMaskIntoConstraints = false

        let formatter = DateFormatter()
        formatter.dateStyle = .medium

        summaryLabel.text = """
        Course Preferences

        Student: \(preferences.studentName.isEmpty
            ? "Not entered" : preferences.studentName)

        Notifications: \(preferences.notificationsEnabled
            ? "Enabled" : "Disabled")

        Learning Mode: \(preferences.learningMode)

        Daily Study: \(Int(preferences.studyHours)) hours

        Start Date: \(formatter.string(from: preferences.startDate))
        """

        view.addSubview(summaryLabel)

        NSLayoutConstraint.activate([
            summaryLabel.centerYAnchor.constraint(
                equalTo: view.centerYAnchor
            ),
            summaryLabel.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 24
            ),
            summaryLabel.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -24
            )
        ])
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        print("Preview: viewWillAppear")
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        print("Preview: viewDidAppear")
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        print("Preview: viewWillDisappear")
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        print("Preview: viewDidDisappear")
    }
}
