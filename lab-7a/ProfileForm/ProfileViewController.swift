import UIKit

final class ProfileViewController: UIViewController {

    private let profileView = ProfileFormView()

    private var selectedCourse = ""

    override func loadView() {
        view = profileView
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Profile Form"

        setupActions()
        setupCoursePicker()
        setupKeyboard()
    }

    private func setupActions() {

        profileView.submitButton.addTarget(
            self,
            action: #selector(submitProfile),
            for: .touchUpInside
        )

        profileView.nameField.delegate = self
        profileView.emailField.delegate = self
    }

    private func setupCoursePicker() {

        profileView.coursePicker.dataSource = self
        profileView.coursePicker.delegate = self

        profileView.courseField.inputView = profileView.coursePicker

        let toolbar = UIToolbar()
        toolbar.sizeToFit()

        let doneButton = UIBarButtonItem(
            title: "Done",
            style: .done,
            target: self,
            action: #selector(closeCoursePicker)
        )

        toolbar.items = [
            UIBarButtonItem(
                barButtonSystemItem: .flexibleSpace,
                target: nil,
                action: nil
            ),
            doneButton
        ]

        profileView.courseField.inputAccessoryView = toolbar
    }

    private func setupKeyboard() {

        let tapGesture = UITapGestureRecognizer(
            target: self,
            action: #selector(dismissKeyboard)
        )

        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }

    @objc private func closeCoursePicker() {
        profileView.courseField.resignFirstResponder()
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }

    @objc private func submitProfile() {

        view.endEditing(true)

        let name = profileView.nameField.text ?? ""
        let email = profileView.emailField.text ?? ""
        let course = selectedCourse

        if let error = ProfileValidator.validate(
            name: name,
            email: email,
            course: course
        ) {

            profileView.errorLabel.text = error.rawValue
            profileView.errorLabel.isHidden = false

            return
        }

        profileView.errorLabel.isHidden = true

        let alert = UIAlertController(
            title: "Profile Submitted",
            message: """
            Name: \(name)
            Email: \(email)
            Course: \(course)
            """,
            preferredStyle: .alert
        )

        alert.addAction(
            UIAlertAction(title: "OK", style: .default)
        )

        present(alert, animated: true)
    }
}

// MARK: - Text Field Delegate

extension ProfileViewController: UITextFieldDelegate {

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {

        if textField == profileView.nameField {
            profileView.emailField.becomeFirstResponder()
        } else {
            profileView.courseField.becomeFirstResponder()
        }

        return true
    }
}

// MARK: - Course Picker

extension ProfileViewController: UIPickerViewDataSource {

    func numberOfComponents(
        in pickerView: UIPickerView
    ) -> Int {
        return 1
    }

    func pickerView(
        _ pickerView: UIPickerView,
        numberOfRowsInComponent component: Int
    ) -> Int {
        return profileView.courses.count
    }
}

extension ProfileViewController: UIPickerViewDelegate {

    func pickerView(
        _ pickerView: UIPickerView,
        titleForRow row: Int,
        forComponent component: Int
    ) -> String? {

        return profileView.courses[row]
    }

    func pickerView(
        _ pickerView: UIPickerView,
        didSelectRow row: Int,
        inComponent component: Int
    ) {

        selectedCourse = profileView.courses[row]

        profileView.courseField.text = selectedCourse
        profileView.errorLabel.isHidden = true
    }
}
