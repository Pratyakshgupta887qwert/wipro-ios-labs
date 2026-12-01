import Foundation

struct RegistrationValidator {

    static func validate(_ registration: Registration) -> String? {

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
            return "Please enter your name."
        }

        if email.isEmpty {
            return "Please enter your email."
        }

        if !email.contains("@") || !email.contains(".") {
            return "Please enter a valid email address."
        }

        if phone.count != 10 {
            return "Please enter a valid 10-digit phone number."
        }

        if registration.event.isEmpty {
            return "Please select an event."
        }

        return nil
    }
}
