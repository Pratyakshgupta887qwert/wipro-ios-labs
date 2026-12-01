
import SwiftUI

struct RegistrationView: View {

    @State private var registration = Registration()
    @State private var errorMessage = ""
    @State private var showConfirmation = false

    @FocusState private var focusedField: Field?

    private enum Field {
        case name
        case email
        case phone
    }

    private let events = [
        "iOS Development Workshop",
        "AI and Machine Learning",
        "Web Development Bootcamp",
        "Cloud Computing Seminar"
    ]

    var body: some View {

        NavigationStack {

            Form {

                Section("Personal Information") {

                    TextField("Full Name", text: $registration.name)
                        .textContentType(.name)
                        .textInputAutocapitalization(.words)
                        .focused($focusedField, equals: .name)
                        .accessibilityIdentifier("registration.name")

                    TextField("Email Address", text: $registration.email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .focused($focusedField, equals: .email)
                        .accessibilityIdentifier("registration.email")

                    TextField("Phone Number", text: $registration.phone)
                        .keyboardType(.numberPad)
                        .focused($focusedField, equals: .phone)
                        .accessibilityIdentifier("registration.phone")
                }

                Section("Event Details") {

                    Picker("Select Event", selection: $registration.event) {
                        ForEach(events, id: \.self) { event in
                            Text(event).tag(event)
                        }
                    }
                    .accessibilityIdentifier("registration.event")

                    Toggle(
                        "Attend Online",
                        isOn: $registration.attendingOnline
                    )
                    .accessibilityIdentifier("registration.onlineToggle")

                    Toggle(
                        "Receive Updates",
                        isOn: $registration.receiveUpdates
                    )
                    .accessibilityIdentifier("registration.updatesToggle")
                }

                if !errorMessage.isEmpty {
                    Section {
                        Text(errorMessage)
                            .foregroundStyle(.red)
                            .accessibilityIdentifier(
                                "registration.validationError"
                            )
                    }
                }

                Section {

                    Button("Submit Registration") {
                        submitRegistration()
                    }
                    .frame(maxWidth: .infinity)
                    .accessibilityIdentifier("registration.submit")
                }
            }
            .navigationTitle("Event Registration")
            .navigationDestination(isPresented: $showConfirmation) {
                ConfirmationView(registration: registration)
            }
            .toolbar {
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()

                    Button("Done") {
                        focusedField = nil
                    }
                }
            }
        }
    }

    private func submitRegistration() {

        focusedField = nil

        if let error = RegistrationValidator.validate(registration) {
            errorMessage = error.message
            return
        }

        errorMessage = ""
        showConfirmation = true
    }
}
