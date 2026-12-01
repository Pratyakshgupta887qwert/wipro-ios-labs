import SwiftUI

struct AppInfoView: View {

    private var appName: String {
        Bundle.main.object(
            forInfoDictionaryKey: "CFBundleDisplayName"
        ) as? String ?? "Event Registration"
    }

    private var version: String {
        Bundle.main.object(
            forInfoDictionaryKey: "CFBundleShortVersionString"
        ) as? String ?? "Unknown"
    }

    private var build: String {
        Bundle.main.object(
            forInfoDictionaryKey: "CFBundleVersion"
        ) as? String ?? "Unknown"
    }

    private var bundleID: String {
        Bundle.main.bundleIdentifier ?? "Unknown"
    }

    var body: some View {
        Form {
            Section("Application") {
                Label(appName, systemImage: "app.fill")

                LabeledContent("Version", value: version)

                LabeledContent("Build", value: build)
            }

            Section("Technical Information") {
                LabeledContent("Bundle ID", value: bundleID)
            }

            Section("About") {
                Text("An event registration application built using SwiftUI.")
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("About App")
        .navigationBarTitleDisplayMode(.inline)
    }
}
