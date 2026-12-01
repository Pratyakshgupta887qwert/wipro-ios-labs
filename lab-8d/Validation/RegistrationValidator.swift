import Foundation

struct RegistrationValidator {

    static func validate(_ registration: Registration) -> String? {

        if registration.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return "Please enter your full name."
        }

        if registration.email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return "Please enter your email address."
        }

        if !registration.email.contains("@") ||
            !registration.email.contains(".") {
            return "Please enter a valid email address."
        }

        let phone = registration.phone.filter { $0.isNumber }

        if phone.count != 10 {
            return "Please enter a valid 10-digit phone number."
        }

        if registration.event.isEmpty {
            return "Please select an event."
        }

        return nil
    }
}
