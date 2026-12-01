import SwiftUI

struct ContentView: View {

    @StateObject private var taskVM = TaskListViewModel()
    @StateObject private var dashboardVM = DashboardViewModel()

    @State private var taskTitle = ""
    @State private var fetchMode = 0

    var body: some View {
        NavigationStack {
            List {

                Section("Task List") {

                    HStack {
                        TextField("Enter task", text: $taskTitle)

                        Button("Add") {
                            taskVM.addTask(title: taskTitle)
                            taskTitle = ""
                        }
                    }

                    ForEach(taskVM.filteredTasks) { task in
                        HStack {
                            Button {
                                taskVM.completeTask(id: task.id)
                            } label: {
                                Image(
                                    systemName: task.isCompleted
                                    ? "checkmark.circle.fill"
                                    : "circle"
                                )
                            }

                            Text(task.title)
                                .strikethrough(task.isCompleted)

                            Spacer()

                            Button(role: .destructive) {
                                taskVM.deleteTask(id: task.id)
                            } label: {
                                Image(systemName: "trash")
                            }
                        }
                    }

                    Text("Completed: \(taskVM.completedCount)")
                }

                Section("Dashboard") {

                    Picker("Mode", selection: $fetchMode) {
                        Text("Success").tag(0)
                        Text("Empty").tag(1)
                        Text("Error").tag(2)
                    }
                    .pickerStyle(.segmented)

                    Button("Fetch Dashboard") {
                        let mode: FetchMode

                        switch fetchMode {
                        case 1:
                            mode = .empty
                        case 2:
                            mode = .failure
                        default:
                            mode = .success
                        }

                        dashboardVM.loadDashboard(mode: mode)
                    }

                    switch dashboardVM.state {

                    case .idle:
                        Text("Ready to fetch data")

                    case .loading:
                        ProgressView("Loading data...")

                        Button("Cancel") {
                            dashboardVM.cancelLoading()
                        }

                    case .success(let data):
                        Text("Welcome, \(data.profile.name)")
                        Text(data.profile.email)

                        ForEach(data.notifications) { notification in
                            Text(notification.message)
                        }

                        if data.notifications.isEmpty {
                            Text("No notifications available")
                        }

                    case .error(let message):
                        Text("Error: \(message)")
                            .foregroundStyle(.red)

                    case .cancelled:
                        Text("Request cancelled")
                            .foregroundStyle(.orange)
                    }
                }
            }
            .navigationTitle("M2 Assessment")
        }
    }
}
