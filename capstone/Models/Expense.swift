
import Foundation

enum ExpenseCategory: String, CaseIterable, Identifiable, Codable {
    case food = "Food"
    case travel = "Travel"
    case shopping = "Shopping"
    case education = "Education"
    case entertainment = "Entertainment"
    case bills = "Bills"
    case other = "Other"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .food: return "fork.knife"
        case .travel: return "car.fill"
        case .shopping: return "bag.fill"
        case .education: return "book.fill"
        case .entertainment: return "gamecontroller.fill"
        case .bills: return "receipt.fill"
        case .other: return "ellipsis.circle.fill"
        }
    }
}

struct Expense: Identifiable, Codable, Equatable {

    let id: UUID
    var title: String
    var amount: Double
    var category: ExpenseCategory
    var date: Date

    init(
        id: UUID = UUID(),
        title: String,
        amount: Double,
        category: ExpenseCategory,
        date: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.amount = amount
        self.category = category
        self.date = date
    }
}
