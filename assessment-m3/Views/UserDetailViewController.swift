import UIKit

class UserDetailViewController: UIViewController {

    private let user: User

    init(user: User) {
        self.user = user
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        return nil
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "User Details"
        view.backgroundColor = .systemBackground

        setupUI()
    }

    private func setupUI() {

        let label = UILabel()

        label.numberOfLines = 0
        label.font = .systemFont(ofSize: 17)
        label.translatesAutoresizingMaskIntoConstraints = false

        label.text = """
        Name: \(user.name)

        Username: \(user.username)

        Email: \(user.email)

        Phone: \(user.phone)

        Website: \(user.website)

        Company: \(user.company.name)

        Address: \(user.address.street),
        \(user.address.city)

        Zipcode: \(user.address.zipcode)
        """

        view.addSubview(label)

        NSLayoutConstraint.activate([
            label.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 30
            ),
            label.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 24
            ),
            label.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -24
            )
        ])
    }
}
