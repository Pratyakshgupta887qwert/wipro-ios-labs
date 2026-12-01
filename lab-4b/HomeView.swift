
import SwiftUI

struct HomeView: View {

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {

                Text("Home Screen")
                    .font(.largeTitle)
                    .bold()

                Text("Welcome to Lifecycle Demo")

                NavigationLink(destination: DetailsView()) {
                    Text("Go to Details Screen")
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
            .navigationTitle("Home")
            .onAppear {
                print("Home Screen Appeared")
            }
            .onDisappear {
                print("Home Screen Disappeared")
            }
        }
    }
}
