import SwiftUI

struct ConfirmationView: View {

    let registration: Registration
    let onRegisterAgain: () -> Void

    var body: some View {
        VStack(spacing: 20) {

            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 75))
                .foregroundStyle(.green)

            Text("Registration Successful!")
                .font(.title.bold())
                .multilineTextAlignment(.center)

            Text("Thank you, \(registration.name).")
                .foregroundStyle(.secondary)

            VStack(alignment: .leading, spacing: 12) {
                Text("Registration Details")
                    .font(.headline)

                Divider()

                detailRow("Name", registration.name)
                detailRow("Email", registration.email)
                detailRow("Phone", registration.phone)
                detailRow("Event", registration.event)

                detailRow(
                    "Attendance",
                    registration.attendingOnline ? "Online" : "In Person"
                )
            }
            .padding()
            .background(.gray.opacity(0.1))
            .clipShape(RoundedRectangle(cornerRadius: 12))

            Button(action: onRegisterAgain) {
                Text("Register Another Participant")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.blue)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }

            Spacer()
        }
        .padding()
    }

    private func detailRow(_ title: String, _ value: String) -> some View {
        HStack(alignment: .top) {
            Text(title)
                .foregroundStyle(.secondary)

            Spacer()

            Text(value)
                .multilineTextAlignment(.trailing)
        }
        .font(.subheadline)
    }
}
