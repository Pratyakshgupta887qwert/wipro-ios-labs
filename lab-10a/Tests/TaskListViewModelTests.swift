import XCTest
@testable import Lab10A

final class TaskListViewModelTests: XCTestCase {

    var viewModel: TaskListViewModel!

    override func setUp() {
        super.setUp()
        viewModel = TaskListViewModel()
    }

    override func tearDown() {
        viewModel = nil
        super.tearDown()
    }

    func testAddTask() {
        viewModel.addTask(title: "Learn SwiftUI")

        XCTAssertEqual(viewModel.tasks.count, 1)
        XCTAssertEqual(viewModel.tasks.first?.title, "Learn SwiftUI")
    }

    func testEmptyTaskIsNotAdded() {
        viewModel.addTask(title: "   ")

        XCTAssertTrue(viewModel.tasks.isEmpty)
    }

    func testToggleTaskCompletion() {
        viewModel.addTask(title: "Complete XCTest")

        let taskID = viewModel.tasks[0].id

        viewModel.toggleTask(id: taskID)

        XCTAssertTrue(viewModel.tasks[0].isCompleted)
    }

    func testDeleteTask() {
        viewModel.addTask(title: "Delete this task")

        let taskID = viewModel.tasks[0].id

        viewModel.deleteTask(id: taskID)

        XCTAssertTrue(viewModel.tasks.isEmpty)
    }

    func testCompletedTasksReturnsOnlyCompletedTasks() {
        viewModel.addTask(title: "Task One")
        viewModel.addTask(title: "Task Two")

        let firstTaskID = viewModel.tasks[0].id

        viewModel.toggleTask(id: firstTaskID)

        XCTAssertEqual(viewModel.completedTasks.count, 1)
        XCTAssertEqual(viewModel.completedTasks[0].title, "Task One")
    }

    func testToggleUnknownTaskDoesNothing() {
        viewModel.addTask(title: "Existing task")

        viewModel.toggleTask(id: UUID())

        XCTAssertFalse(viewModel.tasks[0].isCompleted)
    }
}
