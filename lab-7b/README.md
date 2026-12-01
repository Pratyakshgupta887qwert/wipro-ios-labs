# Lab 7B — Storyboards, View Hierarchy, and Navigation

## Objective

Build a two-screen UIKit application demonstrating view hierarchy, data passing and navigation using UINavigationController.

## Application

Course Directory

### Screen 1: Course List
- Displays available courses.
- Uses UITableView.
- Uses a reusable custom CourseCell.
- Allows users to select a course.

### Screen 2: Course Details
- Displays the selected course name.
- Shows course description.
- Shows course duration.
- Shows instructor information.

## Components Used

- UIViewController
- UINavigationController
- UITableView
- UITableViewCell
- UIStackView
- UILabel
- NSLayoutConstraint

## Data Passing

The selected Course object is passed directly to CourseDetailViewController through its initializer.

No global variables or singleton storage are used.

## Navigation

The application uses UINavigationController.

- pushViewController() opens the detail screen.
- popViewController() returns to the list screen.

## View Hierarchy

UIWindow
└── UINavigationController
    └── CourseListViewController
        └── UITableView
            └── CourseCell
                └── UIStackView
                    ├── Course Name
                    └── Duration

The detail screen is pushed onto the navigation stack when a course is selected.

## Safety

- No force-unwrapped IBOutlet properties.
- Optional navigation controller accessed using optional chaining.
- Table cells are safely type-checked.
- Course data is passed explicitly.

## Screenshots

Add actual screenshots captured from Xcode:

1. Course list screen.
2. Course detail screen.
3. View hierarchy of the list screen.
4. View hierarchy of the detail screen.

## Testing

Test multiple course selections, back navigation, correct data display and the empty state.

## Platform Note

UIKit requires macOS and Xcode. The source files can be edited in GitHub Codespaces, but the application must be built and tested using Xcode.

## Conclusion

This lab demonstrates UIKit screen navigation, model passing, reusable table cells, view hierarchy and safe view-controller setup.
