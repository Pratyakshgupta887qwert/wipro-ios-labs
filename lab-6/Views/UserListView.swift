import SwiftUI

struct UserListView: View {

    @StateObject private var viewModel = UserViewModel()

    var body: some View {
        NavigationStack {
            Group {

                switch viewModel.state {

                case .idle:
                    VStack {
                        Text("Welcome to User Directory")

                        Button("Load Users") {
                            Task {
                                await viewModel.fetchUsers()
                            }
                        }
                    }

                case .loading:
                    ProgressView("Loading users...")

                case .success(let users):
                    List(users) { user in
                        NavigationLink {
                            UserDetailView(user: user)
                        } label: {
                            VStack(alignment: .leading) {
                                Text(user.name)
                                    .font(.headline)

                                Text(user.email)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)

                                Text(user.company.name)
                                    .font(.caption)
                            }
                        }
                    }

                case .empty:
                    VStack(spacing: 12) {
                        Text("No users found")

                        Button("Retry") {
                            Task {
                                await viewModel.fetchUsers()
                            }
                        }
                    }

                case .error(let message):
                    VStack(spacing: 12) {
                        Text(message)
                            .foregroundStyle(.red)

                        Button("Retry") {
                            Task {
                                await viewModel.fetchUsers()
                            }
                        }
                    }
                }
            }
            .navigationTitle("User Directory")
            .toolbar {
                Button("Refresh") {
                    Task {
                        await viewModel.fetchUsers()
                    }
                }
            }
            .task {
                if case .idle = viewModel.state {
                    await viewModel.fetchUsers()
                }
            }
        }
    }
}
