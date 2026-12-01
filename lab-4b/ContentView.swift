
import SwiftUI

struct ContentView: View {

    @State private var refreshCount = 0

    var body: some View {
        HomeView()
            .onAppear {
                refreshData()
            }
    }

    // A small refresh action
    func refreshData() {
        refreshCount += 1
        print("Data refreshed. Count: \(refreshCount)")
    }
}
