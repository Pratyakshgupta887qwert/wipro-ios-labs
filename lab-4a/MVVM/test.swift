
import Foundation

var viewModel = TaskViewModel()

viewModel.addTask(title: "Learn Swift")
viewModel.addTask(title: "Complete Lab 4A")
viewModel.addTask(title: "")

print("All tasks:", viewModel.filteredTasks.count)

viewModel.selectedFilter = .pending
print("Pending tasks:", viewModel.filteredTasks.count)

if let firstTask = viewModel.tasks.first {
    viewModel.completeTask(id: firstTask.id)
}

viewModel.selectedFilter = .completed
print("Completed tasks:", viewModel.filteredTasks.count)

if let firstTask = viewModel.tasks.first {
    viewModel.deleteTask(id: firstTask.id)
}

viewModel.selectedFilter = .all
print("Tasks after delete:", viewModel.filteredTasks.count)
print("Validation message:", viewModel.errorMessage)
