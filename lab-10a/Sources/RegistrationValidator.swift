import Foundation

enum RegistrationError: Error, Equatable {
    case emptyName
    case invalidEmail
    case invalidPhone
}

struct RegistrationValidator {

    static func validate(_ registration: Registration) throws {

        let name = registration.name.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        let email = registration.email.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        let phone = registration.phone.filter {
            $0.isNumber
        }

        if name.isEmpty {
            throw RegistrationError.emptyName
        }

        if !email.contains("@") ||
            !email.contains(".") ||
            email.hasPrefix("@") ||
            email.hasSuffix("@") {
            throw RegistrationError.invalidEmail
        }

        if phone.count != 10 {
            throw RegistrationError.invalidPhone
        }
    }
}
