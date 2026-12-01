import UIKit

class PreferencesViewController: UIViewController, UITextFieldDelegate {

    private let scrollView = UIScrollView()
    private let contentStack = UIStackView()

    private let nameField = UITextField()
    private let notificationSwitch = UISwitch()
    private let modeControl = UISegmentedControl(
        items: ["Online", "Offline", "Hybrid"]
    )
    private let hoursSlider = UISlider()
    private let datePicker = UIDatePicker()

    private let notificationLabel = UILabel()
    private let hoursLabel = UILabel()
    private let summaryLabel = UILabel()

    private let summaryPanel = UIView()

    override func viewDidLoad() {
        super.viewDidLoad()

        print("Preferences: viewDidLoad")

        title = "Course Preferences"
        view.backgroundColor = .systemBackground

        setupUI()
        setupKeyboardHandling()
        updateSummary()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        print("Preferences: viewWillAppear")

        // Refresh data that may have changed on another screen.
        updateSummary()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        print("Preferences: viewDidAppear")
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        print("Preferences: viewWillDisappear")
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        print("Preferences: viewDidDisappear")
    }

    private func setupUI() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentStack.translatesAutoresizingMaskIntoConstraints = false

        contentStack.axis = .vertical
        contentStack.spacing = 18
        contentStack.alignment = .fill

        view.addSubview(scrollView)
        scrollView.addSubview(contentStack)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor
            ),

            contentStack.topAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.topAnchor,
                constant: 20
            ),
            contentStack.leadingAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.leadingAnchor,
                constant: 20
            ),
            contentStack.trailingAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.trailingAnchor,
                constant: -20
            ),
            contentStack.bottomAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.bottomAnchor,
                constant: -20
            ),
            contentStack.widthAnchor.constraint(
                equalTo: scrollView.frameLayoutGuide.widthAnchor,
                constant: -40
            )
        ])

        // Student name
        contentStack.addArrangedSubview(makeHeading("Student Name"))

        nameField.placeholder = "Enter your name"
        nameField.borderStyle = .roundedRect
        nameField.autocapitalizationType = .words
        nameField.returnKeyType = .done
        nameField.delegate = self
        nameField.accessibilityLabel = "Student name"

        nameField.addTarget(
            self,
            action: #selector(nameChanged),
            for: .editingChanged
        )

        contentStack.addArrangedSubview(nameField)

        // Notification switch
        contentStack.addArrangedSubview(makeHeading("Notifications"))

        let switchRow = UIStackView()
        switchRow.axis = .horizontal
        switchRow.alignment = .center
        switchRow.distribution = .equalSpacing

        notificationLabel.text = "Enable notifications"
        notificationLabel.font = .systemFont(ofSize: 16)

        notificationSwitch.isOn = true
        notificationSwitch.accessibilityLabel = "Enable notifications"
        notificationSwitch.addTarget(
            self,
            action: #selector(switchChanged),
            for: .valueChanged
        )

        switchRow.addArrangedSubview(notificationLabel)
        switchRow.addArrangedSubview(notificationSwitch)
        contentStack.addArrangedSubview(switchRow)

        // Learning mode
        contentStack.addArrangedSubview(makeHeading("Learning Mode"))

        modeControl.selectedSegmentIndex = 0
        modeControl.accessibilityLabel = "Learning mode"
        modeControl.addTarget(
            self,
            action: #selector(modeChanged),
            for: .valueChanged
        )

        contentStack.addArrangedSubview(modeControl)

        // Study hours slider
        contentStack.addArrangedSubview(makeHeading("Daily Study Hours"))

        hoursSlider.minimumValue = 1
        hoursSlider.maximumValue = 10
        hoursSlider.value = 3
        hoursSlider.accessibilityLabel = "Daily study hours"

        hoursSlider.addTarget(
            self,
            action: #selector(sliderChanged),
            for: .valueChanged
        )

        hoursLabel.text = "3 hours"
        hoursLabel.textAlignment = .center

        contentStack.addArrangedSubview(hoursSlider)
        contentStack.addArrangedSubview(hoursLabel)

        // Course start date
        contentStack.addArrangedSubview(makeHeading("Start Date"))

        datePicker.datePickerMode = .date
        datePicker.preferredDatePickerStyle = .compact
        datePicker.accessibilityLabel = "Course start date"

        datePicker.addTarget(
            self,
            action: #selector(dateChanged),
            for: .valueChanged
        )

        contentStack.addArrangedSubview(datePicker)

        // Summary panel
        contentStack.addArrangedSubview(makeHeading("Live Summary"))

        summaryPanel.backgroundColor = .secondarySystemBackground
        summaryPanel.layer.cornerRadius = 12
        summaryPanel.translatesAutoresizingMaskIntoConstraints = false

        summaryLabel.numberOfLines = 0
        summaryLabel.font = .systemFont(ofSize: 15)
        summaryLabel.accessibilityLabel = "Preferences summary"

        summaryLabel.translatesAutoresizingMaskIntoConstraints = false
        summaryPanel.addSubview(summaryLabel)

        NSLayoutConstraint.activate([
            summaryLabel.topAnchor.constraint(
                equalTo: summaryPanel.topAnchor,
                constant: 14
            ),
            summaryLabel.leadingAnchor.constraint(
                equalTo: summaryPanel.leadingAnchor,
                constant: 14
            ),
            summaryLabel.trailingAnchor.constraint(
                equalTo: summaryPanel.trailingAnchor,
                constant: -14
            ),
            summaryLabel.bottomAnchor.constraint(
                equalTo: summaryPanel.bottomAnchor,
                constant: -14
            )
        ])

        contentStack.addArrangedSubview(summaryPanel)

        // Preview button
        let previewButton = UIButton(type: .system)
        previewButton.setTitle("Preview Preferences", for: .normal)
        previewButton.titleLabel?.font = .boldSystemFont(ofSize: 17)
        previewButton.backgroundColor = .systemBlue
        previewButton.setTitleColor(.white, for: .normal)
        previewButton.layer.cornerRadius = 10
        previewButton.heightAnchor.constraint(
            equalToConstant: 48
        ).isActive = true

        previewButton.addTarget(
            self,
            action: #selector(openPreview),
            for: .touchUpInside
        )

        contentStack.addArrangedSubview(previewButton)

        // Tap outside the text field to dismiss keyboard
        let tapGesture = UITapGestureRecognizer(
            target: self,
            action: #selector(dismissKeyboard)
        )
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }

    private func makeHeading(_ title: String) -> UILabel {
        let label = UILabel()
        label.text = title
        label.font = .boldSystemFont(ofSize: 17)
        return label
    }

    // MARK: - Control Actions

    @objc private func nameChanged() {
        updateSummary()
    }

    @objc private func switchChanged() {
        updateSummary()
    }

    @objc private func modeChanged() {
        updateSummary()
    }

    @objc private func sliderChanged() {
        hoursLabel.text = "\(Int(hoursSlider.value)) hours"
        updateSummary()
    }

    @objc private func dateChanged() {
        updateSummary()
    }

    // MARK: - Summary

    private func updateSummary() {
        let name = nameField.text?.isEmpty == false
            ? nameField.text!
            : "Not entered"

        let modes = ["Online", "Offline", "Hybrid"]
        let selectedMode = modes[modeControl.selectedSegmentIndex]

        let notifications = notificationSwitch.isOn ? "Enabled" : "Disabled"

        let formatter = DateFormatter()
        formatter.dateStyle = .medium

        let date = formatter.string(from: datePicker.date)

        summaryLabel.text = """
        Student: \(name)
        Notifications: \(notifications)
        Learning Mode: \(selectedMode)
        Daily Study: \(Int(hoursSlider.value)) hours
        Start Date: \(date)
        """
    }

    // MARK: - Navigation

    @objc private func openPreview() {
        view.endEditing(true)

        let preferences = CoursePreferences(
            studentName: nameField.text ?? "",
            notificationsEnabled: notificationSwitch.isOn,
            learningMode: ["Online", "Offline", "Hybrid"][
                modeControl.selectedSegmentIndex
            ],
            studyHours: hoursSlider.value,
            startDate: datePicker.date
        )

        let previewVC = PreviewViewController(preferences: preferences)
        navigationController?.pushViewController(
            previewVC,
            animated: true
        )
    }

    // MARK: - Keyboard

    private func setupKeyboardHandling() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillChangeFrame),
            name: UIResponder.keyboardWillChangeFrameNotification,
            object: nil
        )

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillHide),
            name: UIResponder.keyboardWillHideNotification,
            object: nil
        )
    }

    @objc private func keyboardWillChangeFrame(_ notification: Notification) {
        guard
            let frame = notification.userInfo?[
                UIResponder.keyboardFrameEndUserInfoKey
            ] as? CGRect
        else {
            return
        }

        let keyboardFrame = view.convert(frame, from: nil)
        let overlap = max(0, view.bounds.maxY - keyboardFrame.minY)

        scrollView.contentInset.bottom = overlap
        scrollView.scrollIndicatorInsets.bottom = overlap
    }

    @objc private func keyboardWillHide(_ notification: Notification) {
        scrollView.contentInset.bottom = 0
        scrollView.scrollIndicatorInsets.bottom = 0
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }
}
