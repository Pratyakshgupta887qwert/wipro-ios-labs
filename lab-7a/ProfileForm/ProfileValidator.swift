import Foundation

enum ProfileError: String, Error {
    case emptyName = "Please enter your name."
    case invalidEmail = "Please enter a valid email address."
    case emptyCourse = "Please select your course."
}

struct ProfileValidator {

    static func validate(
        name: String,
        email: String,
        course: String
    ) -> ProfileError? {

        if name.trimmingCharacters(in: .whitespaces).isEmpty {
            return .emptyName
        }

        if !isValidEmail(email) {
            return .invalidEmail
        }

        if course.trimmingCharacters(in: .whitespaces).isEmpty {
            return .emptyCourse
        }

        return nil
    }

    static func isValidEmail(_ email: String) -> Bool {

        let trimmedEmail = email.trimmingCharacters(in: .whitespaces)

        let pattern = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#

        return trimmedEmail.range(
            of: pattern,
            options: .regularExpression
        ) != nil
    }
}
