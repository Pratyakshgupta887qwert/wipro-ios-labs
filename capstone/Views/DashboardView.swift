
import SwiftUI

struct DashboardView: View {

    @Environment(ExpenseStore.self) private var store

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 20) {

                    VStack(alignment: .leading, spacing: 10) {

                        Text("Total Spending")
                            .font(.headline)
                            .foregroundStyle(.white.opacity(0.8))

                        Text(
                            store.totalSpent,
                            format: .currency(code: "INR")
                        )
                        .font(.system(size: 32, weight: .bold))
                        .foregroundStyle(.white)

                        Text("\(store.expenses.count) transactions recorded")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.8))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(22)
                    .background(Color.blue.gradient)
                    .clipShape(RoundedRectangle(cornerRadius: 18))

                    HStack {
                        Text("Recent Transactions")
                            .font(.title3)
                            .fontWeight(.bold)

                        Spacer()

                        Text("\(store.expenses.count) total")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    if store.recentExpenses.isEmpty {

                        ContentUnavailableView(
                            "No Expenses Yet",
                            systemImage: "creditcard",
                            description: Text("Add your first expense to get started.")
                        )

                    } else {

                        ForEach(store.recentExpenses) { expense in
                            ExpenseRowView(expense: expense)
                            Divider()
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("SpendWise")
        }
    }
}
