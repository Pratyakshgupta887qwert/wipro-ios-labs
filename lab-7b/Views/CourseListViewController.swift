import UIKit

final class CourseListViewController: UIViewController {

    private let tableView = UITableView()

    private let courses = Course.sampleCourses

    private let emptyLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Course Directory"

        view.backgroundColor = .systemBackground

        setupTableView()
        setupEmptyState()
    }

    private func setupTableView() {

        tableView.translatesAutoresizingMaskIntoConstraints = false

        tableView.register(
            CourseCell.self,
            forCellReuseIdentifier: CourseCell.identifier
        )

        tableView.dataSource = self
        tableView.delegate = self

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
    }

    private func setupEmptyState() {

        emptyLabel.text = "No courses available"
        emptyLabel.textAlignment = .center
        emptyLabel.font = .preferredFont(forTextStyle: .headline)
        emptyLabel.textColor = .secondaryLabel

        tableView.backgroundView = emptyLabel

        emptyLabel.isHidden = !courses.isEmpty
    }
}

// MARK: - Table View Data Source

extension CourseListViewController: UITableViewDataSource {

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {

        return courses.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: CourseCell.identifier,
            for: indexPath
        ) as? CourseCell else {

            return UITableViewCell(
                style: .default,
                reuseIdentifier: nil
            )
        }

        let course = courses[indexPath.row]

        cell.configure(with: course)

        return cell
    }
}

// MARK: - Table View Delegate

extension CourseListViewController: UITableViewDelegate {

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {

        tableView.deselectRow(
            at: indexPath,
            animated: true
        )

        let selectedCourse = courses[indexPath.row]

        let detailVC = CourseDetailViewController(
            course: selectedCourse
        )

        navigationController?.pushViewController(
            detailVC,
            animated: true
        )
    }
}
