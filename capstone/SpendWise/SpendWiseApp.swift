
import SwiftUI

@main
struct SpendWiseApp: App {

    @State private var expenseStore = ExpenseStore(
        initialExpenses: [
            Expense(
                title: "Lunch",
                amount: 180,
                category: .food
            ),
            Expense(
                title: "Bus Fare",
                amount: 60,
                category: .travel
            ),
            Expense(
                title: "Course Material",
                amount: 450,
                category: .education
            ),
            Expense(
                title: "Shopping",
                amount: 799,
                category: .shopping
            )
        ]
    )

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environment(expenseStore)
        }
    }
}
