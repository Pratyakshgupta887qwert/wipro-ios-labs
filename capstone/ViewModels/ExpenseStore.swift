
import Foundation
import Observation

@Observable
final class ExpenseStore {

    private(set) var expenses: [Expense]

    init(initialExpenses: [Expense] = []) {
        self.expenses = initialExpenses
    }

    // MARK: - Add Expense

    func addExpense(
        title: String,
        amount: Double,
        category: ExpenseCategory,
        date: Date = Date()
    ) throws {

        try ExpenseValidator.validate(
            title: title,
            amount: amount
        )

        let expense = Expense(
            title: title.trimmingCharacters(
                in: .whitespacesAndNewlines
            ),
            amount: amount,
            category: category,
            date: date
        )

        expenses.append(expense)
    }

    // MARK: - Delete Expense

    func deleteExpense(id: UUID) {
        expenses.removeAll { $0.id == id }
    }

    // MARK: - Total Spending

    var totalSpent: Double {
        expenses.reduce(0) { $0 + $1.amount }
    }

    // MARK: - Sorted Transactions

    var sortedExpenses: [Expense] {
        expenses.sorted {
            $0.date > $1.date
        }
    }

    // MARK: - Category-wise Spending

    var categoryTotals: [ExpenseCategory: Double] {

        expenses.reduce(into: [:]) { result, expense in
            result[expense.category, default: 0] += expense.amount
        }
    }

    // MARK: - Recent Transactions

    var recentExpenses: [Expense] {
        Array(sortedExpenses.prefix(5))
    }

    // MARK: - Category Spending

    func spending(for category: ExpenseCategory) -> Double {
        categoryTotals[category, default: 0]
    }
}
