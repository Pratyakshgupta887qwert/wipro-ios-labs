import Foundation

final class TaskListViewModel {

    private(set) var tasks: [TaskItem] = []

    func addTask(title: String) {
        let cleanedTitle = title.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !cleanedTitle.isEmpty else {
            return
        }

        let task = TaskItem(title: cleanedTitle)
        tasks.append(task)
    }

    func toggleTask(id: UUID) {
        guard let index = tasks.firstIndex(where: {
            $0.id == id
        }) else {
            return
        }

        tasks[index].isCompleted.toggle()
    }

    func deleteTask(id: UUID) {
        tasks.removeAll {
            $0.id == id
        }
    }

    var completedTasks: [TaskItem] {
        tasks.filter { $0.isCompleted }
    }
}
