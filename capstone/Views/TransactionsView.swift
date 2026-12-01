
import SwiftUI

struct TransactionsView: View {

    @Environment(ExpenseStore.self) private var store

    var body: some View {

        NavigationStack {

            Group {

                if store.sortedExpenses.isEmpty {

                    ContentUnavailableView(
                        "No Transactions",
                        systemImage: "list.bullet.rectangle",
                        description: Text("Your expenses will appear here.")
                    )

                } else {

                    List {

                        ForEach(store.sortedExpenses) { expense in
                            ExpenseRowView(expense: expense)
                        }
                        .onDelete(perform: deleteExpenses)
                    }
                }
            }
            .navigationTitle("Transactions")
            .toolbar {
                if !store.expenses.isEmpty {
                    EditButton()
                }
            }
        }
    }

    private func deleteExpenses(at offsets: IndexSet) {

        let selectedExpenses = offsets.map {
            store.sortedExpenses[$0]
        }

        for expense in selectedExpenses {
            store.deleteExpense(id: expense.id)
        }
    }
}
