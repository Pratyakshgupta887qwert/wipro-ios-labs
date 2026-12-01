
import SwiftUI

struct AddExpenseView: View {

    @Environment(ExpenseStore.self) private var store

    @State private var title = ""
    @State private var amountText = ""
    @State private var selectedCategory: ExpenseCategory = .food

    @State private var errorMessage = ""
    @State private var showSuccess = false

    var body: some View {

        NavigationStack {

            Form {

                Section("Expense Details") {

                    TextField("Expense Title", text: $title)
                        .accessibilityIdentifier("expense.title")

                    TextField("Amount (₹)", text: $amountText)
                        .keyboardType(.decimalPad)
                        .accessibilityIdentifier("expense.amount")

                    Picker("Category", selection: $selectedCategory) {

                        ForEach(ExpenseCategory.allCases) { category in

                            Label(
                                category.rawValue,
                                systemImage: category.symbol
                            )
                            .tag(category)
                        }
                    }
                    .accessibilityIdentifier("expense.category")
                }

                if !errorMessage.isEmpty {

                    Section {
                        Text(errorMessage)
                            .foregroundStyle(.red)
                            .accessibilityIdentifier("expense.error")
                    }
                }

                Section {

                    Button {
                        saveExpense()
                    } label: {

                        HStack {
                            Spacer()
                            Text("Save Expense")
                                .fontWeight(.semibold)
                            Spacer()
                        }
                    }
                    .accessibilityIdentifier("expense.save")
                }
            }
            .navigationTitle("Add Expense")
            .alert("Expense Added", isPresented: $showSuccess) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Your expense has been saved successfully.")
            }
        }
    }

    private func saveExpense() {

        guard let amount = Double(amountText) else {
            errorMessage = ExpenseValidationError.invalidAmount.message
            return
        }

        do {

            try store.addExpense(
                title: title,
                amount: amount,
                category: selectedCategory
            )

            title = ""
            amountText = ""
            selectedCategory = .food
            errorMessage = ""
            showSuccess = true

        } catch let error as ExpenseValidationError {

            errorMessage = error.message

        } catch {

            errorMessage = "Something went wrong."
        }
    }
}
