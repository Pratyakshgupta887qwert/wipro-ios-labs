import SwiftUI

struct RegistrationView: View {

    @State private var registration = Registration()

    @State private var errorMessage: String?
    @State private var isLoading = false
    @State private var isSubmitted = false

    private let events = [
        "iOS Development Workshop",
        "Web Development Bootcamp",
        "AI and Machine Learning",
        "Cyber Security Workshop"
    ]

    private var isFormComplete: Bool {
        !registration.name.trimmingCharacters(
            in: .whitespacesAndNewlines
        ).isEmpty &&
        !registration.email.trimmingCharacters(
            in: .whitespacesAndNewlines
        ).isEmpty &&
        !registration.phone.isEmpty
    }

    var body: some View {
        Group {
            if isSubmitted {
                ConfirmationView(registration: registration) {
                    resetForm()
                }
            } else {
                registrationForm
            }
        }
        .navigationTitle("Event Registration")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var registrationForm: some View {
        Form {
            Section("Personal Details") {
                TextField("Full Name", text: $registration.name)
                    .textContentType(.name)

                TextField("Email Address", text: $registration.email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()

                TextField("Phone Number", text: $registration.phone)
                    .keyboardType(.phonePad)
            }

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
            }

            Section {
                if let errorMessage {
                    Label(errorMessage, systemImage: "exclamationmark.circle")
                        .foregroundStyle(.red)
                        .font(.footnote)
                }

                Button {
                    Task {
                        await submitRegistration()
                    }
                } label: {
                    HStack {
                        Spacer()

                        if isLoading {
                            ProgressView()
                                .padding(.trailing, 5)
                            Text("Submitting...")
                        } else {
                            Text("Submit Registration")
                        }

                        Spacer()
                    }
                }
                .disabled(!isFormComplete || isLoading)
            } footer: {
                Text("Please complete all required fields.")
            }
        }
    }

    @MainActor
    private func submitRegistration() async {

        if let error = RegistrationValidator.validate(registration) {
            errorMessage = error
            return
        }

        errorMessage = nil
        isLoading = true

        do {
            // Simulates a network request.
            try await Task.sleep(for: .seconds(2))

            isLoading = false
            isSubmitted = true

        } catch {
            isLoading = false
            errorMessage = "Registration failed. Please try again."
        }
    }

    private func resetForm() {
        registration = Registration()
        errorMessage = nil
        isLoading = false
        isSubmitted = false
    }
}
