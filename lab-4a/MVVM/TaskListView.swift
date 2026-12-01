
import SwiftUI

struct TaskListView: View {
    @StateObject private var viewModel = TaskViewModel()
    @State private var newTask = ""

    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    TextField("Enter task name", text: $newTask)
                        .textFieldStyle(RoundedBorderTextFieldStyle())

                    Button("Add") {
                        viewModel.addTask(title: newTask)
                        newTask = ""
                    }
                }
                .padding()

                if !viewModel.errorMessage.isEmpty {
                    Text(viewModel.errorMessage)
                        .foregroundColor(.red)
                }

                Picker("Filter", selection: $viewModel.selectedFilter) {
                    Text("All").tag(TaskFilter.all)
                    Text("Pending").tag(TaskFilter.pending)
                    Text("Completed").tag(TaskFilter.completed)
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding(.horizontal)

                List {
                    ForEach(viewModel.filteredTasks) { task in
                        HStack {
                            Button {
                                viewModel.completeTask(id: task.id)
                            } label: {
                                Image(systemName: task.isCompleted
                                      ? "checkmark.circle.fill"
                                      : "circle")
                            }

                            Text(task.title)
                                .strikethrough(task.isCompleted)

                            Spacer()

                            Button(role: .destructive) {
                                viewModel.deleteTask(id: task.id)
                            } label: {
                                Image(systemName: "trash")
                            }
                        }
                    }
                }
            }
            .navigationTitle("My Tasks")
        }
    }
}
