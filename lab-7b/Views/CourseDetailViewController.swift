import UIKit

final class CourseDetailViewController: UIViewController {

    private let course: Course

    private let nameLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let durationLabel = UILabel()
    private let instructorLabel = UILabel()

    init(course: Course) {
        self.course = course

        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        return nil
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Course Details"
        view.backgroundColor = .systemBackground

        setupViews()
        setupConstraints()
        displayCourse()
    }

    private func setupViews() {

        nameLabel.font = .preferredFont(forTextStyle: .title1)
        nameLabel.adjustsFontForContentSizeCategory = true
        nameLabel.numberOfLines = 0

        descriptionLabel.font = .preferredFont(forTextStyle: .body)
        descriptionLabel.adjustsFontForContentSizeCategory = true
        descriptionLabel.numberOfLines = 0

        durationLabel.font = .preferredFont(forTextStyle: .headline)
        durationLabel.adjustsFontForContentSizeCategory = true

        instructorLabel.font = .preferredFont(forTextStyle: .subheadline)
        instructorLabel.adjustsFontForContentSizeCategory = true

        let stack = UIStackView(
            arrangedSubviews: [
                nameLabel,
                descriptionLabel,
                durationLabel,
                instructorLabel
            ]
        )

        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([

            stack.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: 24
            ),

            stack.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -24
            ),

            stack.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 30
            )
        ])
    }

    private func setupConstraints() {
        // Constraints are configured in setupViews().
    }

    private func displayCourse() {

        nameLabel.text = course.name

        descriptionLabel.text = course.description

        durationLabel.text = "Duration: \(course.duration)"

        instructorLabel.text = "Instructor: \(course.instructor)"
    }
}
