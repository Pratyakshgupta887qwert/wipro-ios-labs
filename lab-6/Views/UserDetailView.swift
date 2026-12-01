import SwiftUI

struct UserDetailView: View {

    let user: User

    var body: some View {
        List {

            Section("Personal Information") {
                Text("Name: \(user.name)")
                Text("Username: \(user.username)")
                Text("Email: \(user.email)")
                Text("Phone: \(user.phone)")
                Text("Website: \(user.website)")
            }

            Section("Address") {
                Text(user.address.street)
                Text(user.address.suite)
                Text(user.address.city)
                Text(user.address.zipcode)
            }

            Section("Company") {
                Text(user.company.name)
            }
        }
        .navigationTitle(user.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
