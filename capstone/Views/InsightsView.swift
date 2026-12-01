
import SwiftUI

struct InsightsView: View {

    @Environment(ExpenseStore.self) private var store

    var body: some View {

        NavigationStack {

            List {

                Section("Spending Overview") {

                    HStack {
                        Text("Total Spending")

                        Spacer()

                        Text(
                            store.totalSpent,
                            format: .currency(code: "INR")
                        )
                        .fontWeight(.bold)
                    }

                    HStack {
                        Text("Categories Used")

                        Spacer()

                        Text(
                            "\(store.categoryTotals.filter { $0.value > 0 }.count)"
                        )
                        .fontWeight(.semibold)
                    }
                }

                Section("Category Breakdown") {

                    if store.categoryTotals.isEmpty {

                        ContentUnavailableView(
                            "No Insights Available",
                            systemImage: "chart.bar",
                            description: Text("Add expenses to see your spending breakdown.")
                        )

                    } else {

                        ForEach(ExpenseCategory.allCases) { category in

                            let amount = store.spending(for: category)

                            if amount > 0 {

                                VStack(alignment: .leading, spacing: 8) {

                                    HStack {

                                        Label(
                                            category.rawValue,
                                            systemImage: category.symbol
                                        )

                                        Spacer()

                                        Text(
                                            amount,
                                            format: .currency(code: "INR")
                                        )
                                        .fontWeight(.semibold)
                                    }

                                    ProgressView(
                                        value: store.totalSpent > 0
                                            ? amount / store.totalSpent
                                            : 0
                                    )
                                }
                                .padding(.vertical, 5)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Insights")
        }
    }
}
