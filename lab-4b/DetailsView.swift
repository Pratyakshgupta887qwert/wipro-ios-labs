
import SwiftUI

struct DetailsView: View {

    var body: some View {
        VStack(spacing: 20) {

            Text("Details Screen")
                .font(.largeTitle)
                .bold()

            Text("This is the second screen.")

            Text("Go back to return to Home.")
        }
        .navigationTitle("Details")
        .onAppear {
            print("Details Screen Appeared")
        }
        .onDisappear {
            print("Details Screen Disappeared")
        }
    }
}
