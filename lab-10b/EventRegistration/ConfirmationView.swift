
import SwiftUI

struct ConfirmationView: View {

    let registration: Registration

    var body: some View {

        VStack(spacing: 20) {

            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 65))
                .foregroundStyle(.green)

            Text("Registration Successful!")
                .font(.title2)
                .fontWeight(.bold)
                .accessibilityIdentifier("registration.successTitle")

            Text("Thank you for registering.")
                .foregroundStyle(.secondary)

            VStack(alignment: .leading, spacing: 12) {

                Text("Registration Details")
                    .font(.headline)

                Text("Name: \(registration.name)")
                Text("Email: \(registration.email)")
                Text("Phone: \(registration.phone)")
                Text("Event: \(registration.event)")

                Text(
                    registration.attendingOnline
                    ? "Mode: Online"
                    : "Mode: Offline"
                )
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(Color.gray.opacity(0.1))
            .clipShape(RoundedRectangle(cornerRadius: 12))

            Spacer()
        }
        .padding()
        .navigationTitle("Confirmation")
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityIdentifier("registration.confirmationScreen")
    }
}
