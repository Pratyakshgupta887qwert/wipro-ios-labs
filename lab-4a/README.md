
# Lab 4A - MVC and MVVM

## Objective
To understand MVC and MVVM architecture by creating a simple Task List application.

## Features
- Add new tasks
- Mark tasks as completed
- Delete tasks
- Filter all, pending and completed tasks
- Validate task names

## MVC Implementation
The MVC version contains three components:

- Model: Stores task details.
- View: Displays the tasks and messages.
- Controller: Handles user actions and updates the model.

## MVVM Implementation
The MVVM version contains:

- Task Model: Stores task information.
- TaskViewModel: Handles adding, deleting, completing, filtering and validation.
- TaskListView: Displays the task list using SwiftUI.

## Architecture

MVC:
View -> Controller -> Model

MVVM:
View <-> ViewModel -> Model

## Comparison

MVC is simple and easy to understand, but the controller can
become large when more functionality is added.

MVVM separates the business logic from the UI. The ViewModel
can be tested independently, which makes the application
easier to maintain.

## Testing
The MVC implementation can be compiled and run using Swift.

The MVVM model and ViewModel can be tested independently
using Swift in the terminal.

The SwiftUI interface requires macOS and Xcode.

## Screenshots
Add screenshots of:
1. MVC task list output.
2. MVVM application with all tasks.
3. MVVM completed filter.
4. MVVM pending filter.

   
<img width="1077" height="368" alt="image" src="https://github.com/user-attachments/assets/e4e9f3f8-038b-422a-be92-289726c0e181" />

