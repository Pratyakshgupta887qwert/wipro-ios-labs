import Foundation
struct Task {
    let id: Int
    var title: String
    var isCompleted: Bool
}

class TaskView {
    func showTasks(_ tasks: [Task]) {
        print("\n------ MY TASKS ------")
        if tasks.isEmpty {
            print("No tasks found.")
        }

        for task in tasks {
            let status = task.isCompleted ? "Completed" : "Pending"
            print("\(task.id). \(task.title) - \(status)")
        }
    }

    func showMessage(_ message: String) {
        print(message)
    }
}

// Controller
class TaskController {
    private var tasks: [Task] = []
    private let view = TaskView()
    private var nextID = 1

    func addTask(title: String) {
        let name = title.trimmingCharacters(in: .whitespaces)

        if name.isEmpty {
            view.showMessage("Task name cannot be empty.")
            return
        }

        let task = Task(id: nextID, title: name, isCompleted: false)
        tasks.append(task)
        nextID += 1

        view.showMessage("Task added successfully.")
    }

    func completeTask(id: Int) {
        if let index = tasks.firstIndex(where: { $0.id == id }) {
            tasks[index].isCompleted = true
            view.showMessage("Task completed.")
        } else {
            view.showMessage("Task not found.")
        }
    }

    func deleteTask(id: Int) {
        if let index = tasks.firstIndex(where: { $0.id == id }) {
            tasks.remove(at: index)
            view.showMessage("Task deleted.")
        } else {
            view.showMessage("Task not found.")
        }
    }

    func showAllTasks() {
        view.showTasks(tasks)
    }

    func showPendingTasks() {
        let pendingTasks = tasks.filter { !$0.isCompleted }
        view.showTasks(pendingTasks)
    }

    func showCompletedTasks() {
        let completedTasks = tasks.filter { $0.isCompleted }
        view.showTasks(completedTasks)
    }
}

// Testing the MVC app
let controller = TaskController()

controller.addTask(title: "Complete Swift Lab")
controller.addTask(title: "Practice MVC and MVVM")
controller.addTask(title: "   ")

controller.showAllTasks()

controller.completeTask(id: 1)

controller.showPendingTasks()
controller.showCompletedTasks()

controller.deleteTask(id: 2)

controller.showAllTasks()
