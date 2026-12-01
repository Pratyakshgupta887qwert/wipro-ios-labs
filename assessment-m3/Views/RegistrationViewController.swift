import UIKit

class RegistrationViewController: UIViewController,
                                  UITextFieldDelegate {

    private let scrollView = UIScrollView()
    private let stackView = UIStackView()

    private let nameField = UITextField()
    private let emailField = UITextField()

    private let errorLabel = UILabel()
    private let submitButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Student Registration"
        view.backgroundColor = .systemBackground

        setupUI()
    }

    private func setupUI() {

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        stackView.translatesAutoresizingMaskIntoConstraints = false

        stackView.axis = .vertical
        stackView.spacing = 18

        view.addSubview(scrollView)
        scrollView.addSubview(stackView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            scrollView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            scrollView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            scrollView.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor
            ),

            stackView.topAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.topAnchor,
                constant: 30
            ),
            stackView.leadingAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.leadingAnchor,
                constant: 24
            ),
            stackView.trailingAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.trailingAnchor,
                constant: -24
            ),
            stackView.bottomAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.bottomAnchor,
                constant: -30
            ),
            stackView.widthAnchor.constraint(
                equalTo: scrollView.frameLayoutGuide.widthAnchor,
                constant: -48
            )
        ])

        let heading = UILabel()
        heading.text = "Welcome!"
        heading.font = .boldSystemFont(ofSize: 28)

        let description = UILabel()
        description.text = "Enter your details to continue."
        description.font = .systemFont(ofSize: 16)
        description.textColor = .secondaryLabel

        // Name field
        nameField.placeholder = "Enter your full name"
        nameField.borderStyle = .roundedRect
        nameField.autocapitalizationType = .words
        nameField.returnKeyType = .next
        nameField.accessibilityLabel = "Full name"
        nameField.delegate = self

        // Email field
        emailField.placeholder = "Enter your email"
        emailField.borderStyle = .roundedRect
        emailField.keyboardType = .emailAddress
        emailField.autocorrectionType = .no
        emailField.autocapitalizationType = .none
        emailField.returnKeyType = .done
        emailField.accessibilityLabel = "Email address"
        emailField.delegate = self

        // Error label
        errorLabel.textColor = .systemRed
        errorLabel.font = .systemFont(ofSize: 14)
        errorLabel.numberOfLines = 0

        // Submit button
        submitButton.setTitle(
            "Continue",
            for: .normal
        )

        submitButton.backgroundColor = .systemBlue
        submitButton.setTitleColor(.white, for: .normal)
        submitButton.layer.cornerRadius = 10

        submitButton.heightAnchor.constraint(
            equalToConstant: 50
        ).isActive = true

        submitButton.addTarget(
            self,
            action: #selector(submitForm),
            for: .touchUpInside
        )

        stackView.addArrangedSubview(heading)
        stackView.addArrangedSubview(description)
        stackView.addArrangedSubview(nameField)
        stackView.addArrangedSubview(emailField)
        stackView.addArrangedSubview(errorLabel)
        stackView.addArrangedSubview(submitButton)

        let tap = UITapGestureRecognizer(
            target: self,
            action: #selector(dismissKeyboard)
        )

        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    @objc private func submitForm() {

        view.endEditing(true)

        do {
            try RegistrationValidator.validate(
                name: nameField.text ?? "",
                email: emailField.text ?? ""
            )

            errorLabel.text = ""

            let listVC = UserListViewController()
            listVC.studentName = nameField.text ?? ""

            navigationController?.pushViewController(
                listVC,
                animated: true
            )

        } catch {
            errorLabel.text = error.localizedDescription
        }
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }

    func textFieldShouldReturn(
        _ textField: UITextField
    ) -> Bool {

        if textField == nameField {
            emailField.becomeFirstResponder()
        } else {
            textField.resignFirstResponder()
        }

        return true
    }
}
