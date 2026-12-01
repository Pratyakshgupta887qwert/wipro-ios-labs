import Foundation

enum RegistrationError: Error, LocalizedError {
    case emptyName
    case emptyEmail
    case invalidEmail

    var errorDescription: String? {
        switch self {
        case .emptyName:
            return "Please enter your name."
        case .emptyEmail:
            return "Please enter your email."
        case .invalidEmail:
            return "Please enter a valid email address."
        }
    }
}

struct RegistrationValidator {

    static func validate(
        name: String,
        email: String
    ) throws {

        let cleanName = name.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        let cleanEmail = email.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !cleanName.isEmpty else {
            throw RegistrationError.emptyName
        }

        guard !cleanEmail.isEmpty else {
            throw RegistrationError.emptyEmail
        }

        let emailPattern =
            #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#

        let range = cleanEmail.range(
            of: emailPattern,
            options: .regularExpression
        )

        guard range != nil else {
            throw RegistrationError.invalidEmail
        }
    }
}
