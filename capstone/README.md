# SpendWise – Personal Expense Tracker

## 1. Problem Statement

Managing daily expenses manually can make it difficult to understand spending habits and control unnecessary expenses.

SpendWise is a SwiftUI-based personal expense tracking application that helps users record expenses, monitor total spending, and understand how their money is distributed across different categories.

## 2. Target Users

- College students
- Working professionals
- Individuals who want to manage daily expenses
- People interested in tracking personal spending habits

## 3. Features

### Dashboard
- Displays total spending.
- Shows the number of recorded transactions.
- Displays the five most recent expenses.

### Transaction History
- Displays all recorded expenses.
- Sorts transactions by date.
- Allows users to delete transactions.

### Add Expense
- Accepts expense title and amount.
- Supports multiple expense categories.
- Validates user input.
- Displays success and validation messages.

### Spending Insights
- Calculates category-wise spending.
- Displays spending distribution.
- Shows total spending and used categories.

## 4. Technologies Used

- Swift
- SwiftUI
- Observation Framework
- XCTest
- Xcode
- iOS Simulator

## 5. Architecture

The application follows an MVVM-inspired structure.

- **Models:** Expense and ExpenseCategory.
- **Views:** Dashboard, Transactions, Add Expense, Insights.
- **ViewModel:** ExpenseStore.
- **Helper:** ExpenseValidator.
- **Testing:** XCTest.

See `architecture.mmd` for the architecture diagram.
<img width="1230" height="680" alt="image" src="https://github.com/user-attachments/assets/74722f1d-d653-46de-b97c-67fd48ff4ab6" />


## 6. Setup Requirements

- macOS
- Xcode
- iOS 17 or later
- iOS Simulator

## 7. How to Run

1. Open the SpendWise Xcode project.
2. Select an iOS Simulator.
3. Build and run the application.
4. Navigate between the four tabs.
5. Add, view, and delete expenses.
6. Check the spending insights.

## 8. Unit Testing

The XCTest suite contains 12 test cases.

Testing includes:
- Expense input validation.
- Empty title validation.
- Invalid amount validation.
- Expense creation and deletion.
- Total spending calculation.
- Category-wise spending.
- Transaction sorting.
- Recent transaction limits.

Run tests using Cmd + U in Xcode.

## 9. Screenshots and Demo

Add screenshots of:
1. Dashboard.
2. Transaction History.
3. Add Expense form.
4. Validation error.
5. Spending Insights.
6. Successful XCTest results.

A 2–4 minute demo should demonstrate adding an expense, checking the dashboard, deleting a transaction, and viewing category insights.

## 10. Limitations

- Expenses are stored in application memory.
- Data is not permanently saved after the app is closed.
- No authentication or user accounts.
- No cloud synchronization.
- No bank account integration.
- No recurring expense functionality.

## 11. Future Improvements

- Persistent storage using SwiftData.
- Monthly budgets and spending limits.
- Charts using Swift Charts.
- Expense search and filtering.
- Export transactions to CSV.
- Face ID authentication.
- Cloud synchronization.

## 12. Conclusion

SpendWise demonstrates the practical application of Swift programming concepts, SwiftUI interface development, state management, collection operations, validation, error handling, and unit testing through a functional expense tracking application.
