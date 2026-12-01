# Assessment Milestone 2 — Architecture and Concurrency

## Objective

Implement MVVM architecture, test ViewModel logic, perform concurrent data fetching, and demonstrate asynchronous states using Swift.

## Tasks Completed

### 1. MVVM Architecture
- Created a TaskItem model.
- Implemented TaskListViewModel.
- Added task creation, completion, deletion and filtering.
- Kept task logic outside the View.
- Added tests for ViewModel operations.

### 2. Concurrent Data Fetching
- Simulated two independent data sources: user profile and notifications.
- Used `async let` to fetch both sources concurrently.
- Combined the results into DashboardData.

### 3. Asynchronous States
Implemented:
- Idle
- Loading
- Success
- Error
- Cancelled

Also tested the empty-result scenario.

### 4. Main Actor
Used `@MainActor` for ViewModel state to ensure UI-related updates are isolated to the main actor.

### 5. Viva Topics
Studied:
- Grand Central Dispatch (GCD)
- async/await
- Task
- Task Groups
- Cancellation
- MVVM architecture
- Main Actor

## Project Structure

- TaskList: Task model and ViewModel.
- Dashboard: Data models, service and ViewModel.
- App: SwiftUI application.
- Tests: Command-line ViewModel and concurrency tests.

## Running Tests in GitHub Codespaces

Task-list tests:

```bash
swiftc -swift-version 6 TaskList/TaskItem.swift TaskList/TaskListViewModel.swift Tests/main.swift -o M2Tests
./M2Tests
```

Dashboard concurrency test:

```bash
swiftc -swift-version 6 Dashboard/DashboardModels.swift Dashboard/DashboardService.swift Tests/DashboardTest.swift -o DashboardTest
./DashboardTest
```

## Platform Note

The Foundation-based models, services and tests can be compiled in GitHub Codespaces using Swift.

The SwiftUI application requires macOS and Xcode to build and run.

## Conclusion

This milestone demonstrates separation of concerns through MVVM, basic ViewModel testing, concurrent data fetching, asynchronous state management and safe UI updates using the main actor.
