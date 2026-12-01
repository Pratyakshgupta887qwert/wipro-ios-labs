
import Foundation

enum TaskFilter {
    case all
    case pending
    case completed
}

struct TaskViewModel {
    var tasks: [Task] = []
    var selectedFilter: TaskFilter = .all
    var errorMessage = ""

    var filteredTasks: [Task] {
        switch selectedFilter {
        case .all:
            return tasks
        case .pending:
            return tasks.filter { !$0.isCompleted }
        case .completed:
            return tasks.filter { $0.isCompleted }
        }
    }

    mutating func addTask(title: String) {
        let name = title.trimmingCharacters(in: .whitespaces)

        guard !name.isEmpty else {
            errorMessage = "Please enter a task name."
            return
        }

        tasks.append(Task(title: name))
        errorMessage = ""
    }

    mutating func completeTask(id: UUID) {
        guard let index = tasks.firstIndex(where: { $0.id == id }) else {
            return
        }

        tasks[index].isCompleted.toggle()
    }

    mutating func deleteTask(id: UUID) {
        tasks.removeAll { $0.id == id }
    }
}

// import Foundation

// enum TaskFilter {
//     case all
//     case pending
//     case completed
// }

// class TaskViewModel: ObservableObject {
//     @Published var tasks: [Task] = []
//     @Published var selectedFilter: TaskFilter = .all
//     @Published var errorMessage = ""

//     var filteredTasks: [Task] {
//         switch selectedFilter {
//         case .all:
//             return tasks
//         case .pending:
//             return tasks.filter { !$0.isCompleted }
//         case .completed:
//             return tasks.filter { $0.isCompleted }
//         }
//     }

//     func addTask(title: String) {
//         let name = title.trimmingCharacters(in: .whitespaces)

//         guard !name.isEmpty else {
//             errorMessage = "Please enter a task name."
//             return
//         }

//         tasks.append(Task(title: name))
//         errorMessage = ""
//     }

//     func completeTask(id: UUID) {
//         guard let index = tasks.firstIndex(where: { $0.id == id }) else {
//             return
//         }

//         tasks[index].isCompleted.toggle()
//     }

//     func deleteTask(id: UUID) {
//         tasks.removeAll { $0.id == id }
//     }
// }
