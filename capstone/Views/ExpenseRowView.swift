
import SwiftUI

struct ExpenseRowView: View {

    let expense: Expense

    var body: some View {

        HStack(spacing: 12) {

            Image(systemName: expense.category.symbol)
                .font(.title3)
                .foregroundStyle(.blue)
                .frame(width: 42, height: 42)
                .background(Color.blue.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 4) {

                Text(expense.title)
                    .font(.headline)

                Text(expense.category.rawValue)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(expense.date.formatted(date: .abbreviated, time: .omitted))
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text(expense.amount, format: .currency(code: "INR"))
                .fontWeight(.semibold)
        }
        .padding(.vertical, 5)
    }
}
