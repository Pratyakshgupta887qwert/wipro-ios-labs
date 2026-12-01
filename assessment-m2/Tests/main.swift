import Foundation

@main
struct M2Tests {

    @MainActor
    static func main() async {

        print("Starting M2 tests...\n")

        // Test 1: Add task
        let taskVM = TaskListViewModel()

        taskVM.addTask(title: "Learn Swift")
        taskVM.addTask(title: "Practice async await")

        assert(taskVM.tasks.count == 2)
        print("Test 1 passed: Tasks added")

        // Test 2: Empty task validation
        taskVM.addTask(title: "   ")

        assert(taskVM.tasks.count == 2)
        print("Test 2 passed: Empty task rejected")

        // Test 3: Complete task
        let firstTask = taskVM.tasks[0]

        taskVM.completeTask(id: firstTask.id)

        assert(taskVM.completedCount == 1)
        print("Test 3 passed: Task completed")

        // Test 4: Filter pending tasks
        assert(taskVM.showPendingTasks().count == 1)
        print("Test 4 passed: Pending task filter")

        // Test 5: Filter completed tasks
        assert(taskVM.showCompletedTasks().count == 1)
        print("Test 5 passed: Completed task filter")

        // Test 6: Delete task
        let secondTask = taskVM.tasks[1]

        taskVM.deleteTask(id: secondTask.id)

        assert(taskVM.tasks.count == 1)
        print("Test 6 passed: Task deleted")

        print("\nAll task-list tests passed!")
    }
}
