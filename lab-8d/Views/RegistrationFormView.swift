import SwiftUI

struct RegistrationFormView: View {

    @State private var registration = Registration()
    @State private var validationMessage: String?
    @State private var showSuccess = false

    private let events = [
        "iOS Development Workshop",
        "Web Development Bootcamp",
        "AI and Machine Learning",
        "Cloud Computing Seminar",
        "Cyber Security Workshop"
    ]

    // Checks whether all required fields have some input.
    private var isFormComplete: Bool {
        !registration.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !registration.email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !registration.phone.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !registration.event.isEmpty
    }

    var body: some View {
        NavigationStack {
            Group {
                if showSuccess {
                    SuccessView(registration: registration) {
                        resetForm()
                    }
                } else {
                    registrationForm
                }
            }
            .navigationTitle(
                showSuccess ? "Registration Complete" : "Event Registration"
            )
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var registrationForm: some View {
        Form {
            // Personal Details
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    TextField(
                        "Enter your full name",
                        text: $registration.name,
                        axis: .vertical
                    )
                    .lineLimit(1...2)
                    .textContentType(.name)

                    TextField(
                        "Enter your email",
                        text: $registration.email
                    )
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()

                    TextField(
                        "Enter your phone number",
                        text: $registration.phone
                    )
                    .keyboardType(.phonePad)
                }
                .padding(.vertical, 5)
            } header: {
                Text("Personal Details")
            } footer: {
                Text("Enter your name, email address and phone number.")
            }

            // Event Selection
            Section("Event Preferences") {
                Picker("Select Event", selection: $registration.event) {
                    ForEach(events, id: \.self) { event in
                        Text(event).tag(event)
                    }
                }

                Toggle(
                    "Attend Online",
                    isOn: $registration.attendingOnline
                )

                Toggle(
                    "Receive Event Updates",
                    isOn: $registration.receiveUpdates
                )
            }

            // Validation and Submission
            Section {
                if let message = validationMessage {
                    Label(message, systemImage: "exclamationmark.circle.fill")
                        .foregroundStyle(.red)
                        .font(.footnote)
                }

                Button(action: submitRegistration) {
                    HStack {
                        Spacer()
                        Text("Submit Registration")
                            .fontWeight(.semibold)
                        Spacer()
                    }
                }
                .disabled(!isFormComplete)
            } footer: {
                Text("All personal details are required.")
            }
        }
    }

    private func submitRegistration() {
        if let error = RegistrationValidator.validate(registration) {
            validationMessage = error
            return
        }

        validationMessage = nil
        showSuccess = true
    }

    private func resetForm() {
        registration = Registration()
        validationMessage = nil
        showSuccess = false
    }
}
