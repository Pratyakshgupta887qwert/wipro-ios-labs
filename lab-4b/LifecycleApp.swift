
import SwiftUI

@main
struct LifecycleApp: App {

    @Environment(\.scenePhase) private var scenePhase

    init() {
        print("App Initialized")
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .onChange(of: scenePhase) { oldPhase, newPhase in
            switch newPhase {
            case .active:
                print("Scene is Active")

            case .inactive:
                print("Scene is Inactive")

            case .background:
                print("Scene entered Background")

            @unknown default:
                print("Unknown Scene State")
            }
        }
    }
}
