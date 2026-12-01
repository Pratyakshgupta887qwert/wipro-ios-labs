
import Foundation

enum RegistrationError: Error, Equatable {
    case emptyName
    case invalidEmail
    case invalidPhone

    var message: String {
        switch self {
        case .emptyName:
            return "Please enter your name."
        case .invalidEmail:
            return "Please enter a valid email address."
        case .invalidPhone:
            return "Please enter a valid 10-digit phone number."
        }
    }
}

struct RegistrationValidator {

    static func validate(_ registration: Registration) -> RegistrationError? {

        let name = registration.name.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        let email = registration.email.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        let phone = registration.phone.filter { $0.isNumber }

        if name.isEmpty {
            return .emptyName
        }

        if !email.contains("@") ||
            !email.contains(".") ||
            email.hasPrefix("@") ||
            email.hasSuffix("@") {
            return .invalidEmail
        }

        if phone.count != 10 {
            return .invalidPhone
        }

        return nil
    }
}
