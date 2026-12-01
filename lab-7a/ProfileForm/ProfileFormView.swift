import UIKit

final class ProfileFormView: UIView {

    let titleLabel = UILabel()

    let nameField = UITextField()
    let emailField = UITextField()
    let courseField = UITextField()

    let submitButton = UIButton(type: .system)

    let errorLabel = UILabel()

    let coursePicker = UIPickerView()

    let courses = [
        "Computer Science",
        "Information Technology",
        "Electronics",
        "Mechanical",
        "Civil"
    ]

    override init(frame: CGRect) {
        super.init(frame: frame)

        backgroundColor = .systemBackground

        setupViews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupViews() {

        titleLabel.text = "Create Profile"
        titleLabel.font = .preferredFont(forTextStyle: .largeTitle)
        titleLabel.adjustsFontForContentSizeCategory = true
        titleLabel.textAlignment = .center

        nameField.placeholder = "Enter your name"
        nameField.borderStyle = .roundedRect
        nameField.autocapitalizationType = .words
        nameField.textContentType = .name
        nameField.returnKeyType = .next
        nameField.accessibilityLabel = "Full name"

        emailField.placeholder = "Enter your email"
        emailField.borderStyle = .roundedRect
        emailField.keyboardType = .emailAddress
        emailField.autocapitalizationType = .none
        emailField.autocorrectionType = .no
        emailField.textContentType = .emailAddress
        emailField.returnKeyType = .next
        emailField.accessibilityLabel = "Email address"

        courseField.placeholder = "Select your course"
        courseField.borderStyle = .roundedRect
        courseField.textContentType = .none
        courseField.accessibilityLabel = "Course"

        coursePicker.accessibilityLabel = "Course options"

        submitButton.setTitle("Submit Profile", for: .normal)
        submitButton.titleLabel?.font = .preferredFont(forTextStyle: .headline)
        submitButton.titleLabel?.adjustsFontForContentSizeCategory = true
        submitButton.backgroundColor = .systemBlue
        submitButton.tintColor = .white
        submitButton.layer.cornerRadius = 10
        submitButton.accessibilityLabel = "Submit profile"

        errorLabel.textColor = .systemRed
        errorLabel.font = .preferredFont(forTextStyle: .footnote)
        errorLabel.adjustsFontForContentSizeCategory = true
        errorLabel.numberOfLines = 0
        errorLabel.textAlignment = .center
        errorLabel.isHidden = true

        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            nameField,
            emailField,
            courseField,
            errorLabel,
            submitButton
        ])

        stack.axis = .vertical
        stack.spacing = 18
        stack.translatesAutoresizingMaskIntoConstraints = false

        addSubview(stack)

        NSLayoutConstraint.activate([

            stack.leadingAnchor.constraint(
                equalTo: safeAreaLayoutGuide.leadingAnchor,
                constant: 24
            ),

            stack.trailingAnchor.constraint(
                equalTo: safeAreaLayoutGuide.trailingAnchor,
                constant: -24
            ),

            stack.centerYAnchor.constraint(
                equalTo: safeAreaLayoutGuide.centerYAnchor
            ),

            nameField.heightAnchor.constraint(equalToConstant: 50),
            emailField.heightAnchor.constraint(equalToConstant: 50),
            courseField.heightAnchor.constraint(equalToConstant: 50),
            submitButton.heightAnchor.constraint(equalToConstant: 52)
        ])
    }

    private func setupConstraints() {
        // Constraints are configured in setupViews().
    }
}
