import Foundation

#if canImport(Combine)
import Combine
#endif

@MainActor
final class TaskListViewModel {

    #if canImport(Combine)
    @Published private(set) var tasks: [TaskItem] = []
    #else
    private(set) var tasks: [TaskItem] = []
    #endif

    var filteredTasks: [TaskItem] {
        tasks
    }

    var completedCount: Int {
        tasks.filter { $0.isCompleted }.count
    }

    func addTask(title: String) {
        let newTitle = title.trimmingCharacters(in: .whitespaces)

        guard !newTitle.isEmpty else {
            return
        }

        tasks.append(TaskItem(title: newTitle))
    }

    func completeTask(id: UUID) {
        guard let index = tasks.firstIndex(where: { $0.id == id }) else {
            return
        }

        tasks[index].isCompleted.toggle()
    }

    func deleteTask(id: UUID) {
        tasks.removeAll { $0.id == id }
    }

    func showPendingTasks() -> [TaskItem] {
        tasks.filter { !$0.isCompleted }
    }

    func showCompletedTasks() -> [TaskItem] {
        tasks.filter { $0.isCompleted }
    }
}

#if canImport(Combine)
extension TaskListViewModel: ObservableObject {}
#endif
