
import UIKit

class ViewController: UIViewController {

    let loadButton = UIButton(type: .system)
    let activityIndicator = UIActivityIndicatorView(style: .large)
    let resultLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground
        setupUI()

        print("View Loaded")
        print("Main Thread:", Thread.isMainThread)
    }

    // MARK: - UI Setup

    func setupUI() {

        loadButton.setTitle("Load Data", for: .normal)
        loadButton.titleLabel?.font = .systemFont(ofSize: 18)
        loadButton.addTarget(
            self,
            action: #selector(loadData),
            for: .touchUpInside
        )

        activityIndicator.hidesWhenStopped = true

        resultLabel.text = "Press the button to load data"
        resultLabel.textAlignment = .center
        resultLabel.numberOfLines = 0

        let stackView = UIStackView(
            arrangedSubviews: [
                loadButton,
                activityIndicator,
                resultLabel
            ]
        )

        stackView.axis = .vertical
        stackView.spacing = 25
        stackView.alignment = .center
        stackView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stackView)

        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            ),
            stackView.centerYAnchor.constraint(
                equalTo: view.centerYAnchor
            ),
            stackView.leadingAnchor.constraint(
                greaterThanOrEqualTo: view.leadingAnchor,
                constant: 20
            ),
            stackView.trailingAnchor.constraint(
                lessThanOrEqualTo: view.trailingAnchor,
                constant: -20
            )
        ])
    }

    // MARK: - Button Action

    @objc func loadData() {

        // Prevent multiple button clicks
        loadButton.isEnabled = false
        activityIndicator.startAnimating()
        resultLabel.text = "Loading..."

        print("Button Clicked")
        print("Main Thread:", Thread.isMainThread)

        // Run slow operation in background
        DispatchQueue.global(qos: .userInitiated).async {

            print("Background work started")
            print("Main Thread:", Thread.isMainThread)

            // Simulate a slow operation
            Thread.sleep(forTimeInterval: 3)

            let result = "Data loaded successfully!"

            print("Background work completed")

            // Update UI on the main queue after a delay
            DispatchQueue.main.asyncAfter(
                deadline: .now() + 1
            ) {

                print("Updating UI")
                print("Main Thread:", Thread.isMainThread)

                self.resultLabel.text = result

                self.activityIndicator.stopAnimating()
                self.loadButton.isEnabled = true

                print("UI Updated Successfully")
            }
        }
    }
}
