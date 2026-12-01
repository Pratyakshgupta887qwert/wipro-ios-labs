import SwiftUI

struct SuccessView: View {

    let registration: Registration
    let onRegisterAnother: () -> Void

    var body: some View {
        VStack(spacing: 20) {

            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 75))
                .foregroundStyle(.green)

            Text("Registration Successful!")
                .font(.title.bold())
                .multilineTextAlignment(.center)

            Text("Thank you, \(registration.name). Your registration has been received.")
                .multilineTextAlignment(.center)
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
                detailRow(
                    "Event Updates",
                    registration.receiveUpdates ? "Enabled" : "Disabled"
                )
            }
            .padding()
            .background(.gray.opacity(0.10))
            .clipShape(RoundedRectangle(cornerRadius: 12))

            Button(action: onRegisterAnother) {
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

            Spacer(minLength: 12)

            Text(value)
                .multilineTextAlignment(.trailing)
        }
        .font(.subheadline)
    }
}
