import SwiftUI

struct SettingsView: View {

    var body: some View {
        NavigationStack {
            List {
                Section("General") {
                    NavigationLink {
                        AppInfoView()
                    } label: {
                        Label("About App", systemImage: "info.circle")
                    }
                }

                Section("Application") {
                    Label(
                        "No special permissions required",
                        systemImage: "checkmark.shield"
                    )
                    .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Settings")
        }
    }
}
