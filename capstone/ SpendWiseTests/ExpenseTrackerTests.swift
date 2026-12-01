
import XCTest
@testable import SpendWise

final class ExpenseTrackerTests: XCTestCase {

    // MARK: - Test Helper

    private func makeExpense(
        title: String = "Lunch",
        amount: Double = 200,
        category: ExpenseCategory = .food,
        date: Date = Date()
    ) -> Expense {

        Expense(
            title: title,
            amount: amount,
            category: category,
            date: date
        )
    }

    // MARK: - Validation Tests

    func testValidExpenseInput() {

        XCTAssertNoThrow(
            try ExpenseValidator.validate(
                title: "Lunch",
                amount: 200
            )
        )
    }

    func testEmptyTitleThrowsError() {

        XCTAssertThrowsError(
            try ExpenseValidator.validate(
                title: "",
                amount: 200
            )
        ) { error in

            XCTAssertEqual(
                error as? ExpenseValidationError,
                .emptyTitle
            )
        }
    }

    func testWhitespaceTitleThrowsError() {

        XCTAssertThrowsError(
            try ExpenseValidator.validate(
                title: "   ",
                amount: 200
            )
        ) { error in

            XCTAssertEqual(
                error as? ExpenseValidationError,
                .emptyTitle
            )
        }
    }

    func testZeroAmountThrowsError() {

        XCTAssertThrowsError(
            try ExpenseValidator.validate(
                title: "Lunch",
                amount: 0
            )
        ) { error in

            XCTAssertEqual(
                error as? ExpenseValidationError,
                .invalidAmount
            )
        }
    }

    func testNegativeAmountThrowsError() {

        XCTAssertThrowsError(
            try ExpenseValidator.validate(
                title: "Lunch",
                amount: -100
            )
        )
    }

    func testInfiniteAmountThrowsError() {

        XCTAssertThrowsError(
            try ExpenseValidator.validate(
                title: "Lunch",
                amount: .infinity
            )
        )
    }

    // MARK: - Expense Store Tests

    func testAddExpense() throws {

        let store = ExpenseStore()

        try store.addExpense(
            title: "Lunch",
            amount: 200,
            category: .food
        )

        XCTAssertEqual(store.expenses.count, 1)
        XCTAssertEqual(store.expenses.first?.title, "Lunch")
    }

    func testTotalSpendingCalculation() {

        let expenses = [
            makeExpense(amount: 100),
            makeExpense(amount: 200),
            makeExpense(amount: 300)
        ]

        let store = ExpenseStore(initialExpenses: expenses)

        XCTAssertEqual(store.totalSpent, 600)
    }

    func testDeleteExpense() {

        let expense = makeExpense()
        let store = ExpenseStore(initialExpenses: [expense])

        store.deleteExpense(id: expense.id)

        XCTAssertTrue(store.expenses.isEmpty)
    }

    func testCategoryWiseSpending() {

        let expenses = [
            makeExpense(amount: 100, category: .food),
            makeExpense(amount: 200, category: .food),
            makeExpense(amount: 300, category: .travel)
        ]

        let store = ExpenseStore(initialExpenses: expenses)

        XCTAssertEqual(store.spending(for: .food), 300)
        XCTAssertEqual(store.spending(for: .travel), 300)
    }

    func testExpensesAreSortedByNewestDate() {

        let oldDate = Date(timeIntervalSince1970: 1000)
        let newDate = Date(timeIntervalSince1970: 2000)

        let oldExpense = makeExpense(
            title: "Old",
            date: oldDate
        )

        let newExpense = makeExpense(
            title: "New",
            date: newDate
        )

        let store = ExpenseStore(
            initialExpenses: [oldExpense, newExpense]
        )

        XCTAssertEqual(
            store.sortedExpenses.first?.title,
            "New"
        )
    }

    func testRecentExpensesReturnsMaximumFive() {

        let expenses = (1...8).map { index in
            makeExpense(
                title: "Expense \(index)",
                amount: Double(index),
                date: Date(
                    timeIntervalSince1970: Double(index)
                )
            )
        }

        let store = ExpenseStore(initialExpenses: expenses)

        XCTAssertEqual(store.recentExpenses.count, 5)
        XCTAssertEqual(store.recentExpenses.first?.title, "Expense 8")
    }
}
