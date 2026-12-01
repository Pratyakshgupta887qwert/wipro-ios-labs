
import Foundation

enum ExpenseValidationError: Error, Equatable {
    case emptyTitle
    case invalidAmount

    var message: String {
        switch self {
        case .emptyTitle:
            return "Please enter an expense title."
        case .invalidAmount:
            return "Amount must be greater than zero."
        }
    }
}

struct ExpenseValidator {

    static func validate(
        title: String,
        amount: Double
    ) throws {

        let trimmedTitle = title.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !trimmedTitle.isEmpty else {
            throw ExpenseValidationError.emptyTitle
        }

        guard amount.isFinite && amount > 0 else {
            throw ExpenseValidationError.invalidAmount
        }
    }
}
