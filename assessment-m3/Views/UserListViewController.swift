import UIKit

@MainActor
class UserListViewController: UIViewController,
                              UITableViewDataSource,
                              UITableViewDelegate {

    var studentName = ""

    private let tableView = UITableView()
    private let service = UserService()

    private var users: [User] = []
    private var loadTask: Task<Void, Never>?

    private let stateStack = UIStackView()
    private let stateLabel = UILabel()
    private let activityIndicator = UIActivityIndicatorView(
        style: .large
    )

    private let retryButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "User Directory"
        view.backgroundColor = .systemBackground

        setupTableView()
        setupStateView()

        fetchUsers()
    }

    private func setupTableView() {

        tableView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(tableView)

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            tableView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            tableView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            tableView.bottomAnchor.constraint(
                equalTo: view.bottomAnchor
            )
        ])

        tableView.dataSource = self
        tableView.delegate = self

        tableView.register(
            UITableViewCell.self,
            forCellReuseIdentifier: "UserCell"
        )
    }

    private func setupStateView() {

        stateStack.axis = .vertical
        stateStack.alignment = .center
        stateStack.spacing = 12

        stateLabel.textAlignment = .center
        stateLabel.numberOfLines = 0
        stateLabel.textColor = .secondaryLabel

        retryButton.setTitle("Retry", for: .normal)
        retryButton.addTarget(
            self,
            action: #selector(retryLoading),
            for: .touchUpInside
        )

        stateStack.addArrangedSubview(activityIndicator)
        stateStack.addArrangedSubview(stateLabel)
        stateStack.addArrangedSubview(retryButton)

        tableView.backgroundView = stateStack
    }

    // MARK: - API

    private func fetchUsers() {

        loadTask?.cancel()

        users = []
        tableView.reloadData()

        retryButton.isHidden = true
        stateLabel.text = "Loading users..."
        activityIndicator.startAnimating()

        loadTask = Task {

            do {
                let result = try await service.fetchUsers()

                guard !Task.isCancelled else {
                    return
                }

                users = result
                activityIndicator.stopAnimating()

                if users.isEmpty {
                    showEmptyState()
                } else {
                    tableView.backgroundView = nil
                    tableView.reloadData()
                }

            } catch {

                guard !Task.isCancelled else {
                    return
                }

                activityIndicator.stopAnimating()
                showErrorState(error.localizedDescription)
            }
        }
    }

    private func showEmptyState() {

        stateLabel.text = "No users found."
        retryButton.isHidden = true

        tableView.backgroundView = stateStack
    }

    private func showErrorState(_ message: String) {

        stateLabel.text = "Failed to load users.\n\(message)"
        retryButton.isHidden = false

        tableView.backgroundView = stateStack
    }

    @objc private func retryLoading() {
        fetchUsers()
    }

    // MARK: - Table View

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        return users.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "UserCell",
            for: indexPath
        )

        let user = users[indexPath.row]

        var content = cell.defaultContentConfiguration()

        content.text = user.name
        content.secondaryText = user.email

        cell.contentConfiguration = content
        cell.accessoryType = .disclosureIndicator

        return cell
    }

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {

        tableView.deselectRow(
            at: indexPath,
            animated: true
        )

        let selectedUser = users[indexPath.row]

        let detailVC = UserDetailViewController(
            user: selectedUser
        )

        navigationController?.pushViewController(
            detailVC,
            animated: true
        )
    }

    deinit {
        loadTask?.cancel()
    }
}
