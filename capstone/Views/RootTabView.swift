
import SwiftUI

struct RootTabView: View {

    var body: some View {

        TabView {

            DashboardView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            TransactionsView()
                .tabItem {
                    Label("Transactions", systemImage: "list.bullet")
                }

            AddExpenseView()
                .tabItem {
                    Label("Add Expense", systemImage: "plus.circle.fill")
                }

            InsightsView()
                .tabItem {
                    Label("Insights", systemImage: "chart.pie.fill")
                }
        }
    }
}
