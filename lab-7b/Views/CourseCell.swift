import UIKit

final class CourseCell: UITableViewCell {

    static let identifier = "CourseCell"

    private let nameLabel = UILabel()
    private let durationLabel = UILabel()

    override init(
        style: UITableViewCell.CellStyle,
        reuseIdentifier: String?
    ) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        setupCell()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupCell() {

        nameLabel.font = .preferredFont(forTextStyle: .headline)
        nameLabel.adjustsFontForContentSizeCategory = true

        durationLabel.font = .preferredFont(forTextStyle: .subheadline)
        durationLabel.textColor = .secondaryLabel
        durationLabel.adjustsFontForContentSizeCategory = true

        let stack = UIStackView(
            arrangedSubviews: [
                nameLabel,
                durationLabel
            ]
        )

        stack.axis = .vertical
        stack.spacing = 6
        stack.translatesAutoresizingMaskIntoConstraints = false

        contentView.addSubview(stack)

        NSLayoutConstraint.activate([

            stack.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 16
            ),

            stack.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -16
            ),

            stack.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: 12
            ),

            stack.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -12
            )
        ])

        accessoryType = .disclosureIndicator
    }

    func configure(with course: Course) {

        nameLabel.text = course.name
        durationLabel.text = "Duration: \(course.duration)"
    }
}
