# Lab 7C — UI Controls and View Lifecycle

## Objective
To implement UIKit controls, update UI based on user interactions, and understand the UIViewController lifecycle.

## Implementation
Created a Course Preferences application using UIKit and programmatic Auto Layout.

The application contains:
- UITextField for student name.
- UISwitch for notifications.
- UISegmentedControl for learning mode.
- UISlider for daily study hours.
- UIDatePicker for course start date.
- A live summary panel that updates whenever a control changes.
- A Preview screen using UINavigationController.

## Lifecycle Observation
The following lifecycle methods were implemented and observed using console logs:

1. `viewDidLoad()` — Initializes UI components and constraints.
2. `viewWillAppear()` — Refreshes the summary before the screen appears.
3. `viewDidAppear()` — Confirms that the screen is visible.
4. `viewWillDisappear()` — Executes before navigating away.
5. `viewDidDisappear()` — Executes after the screen disappears.

When navigating to the Preview screen, the Preferences screen disappears. When navigating back, its `viewWillAppear()` method executes again without repeating `viewDidLoad()`.

## Keyboard Handling
Keyboard notifications were used to adjust the scroll view's bottom inset. The keyboard can be dismissed using the Return key or by tapping outside the text field.

## Conclusion
Successfully implemented multiple UIKit controls, real-time UI updates, navigation, lifecycle logging, and keyboard handling. The application demonstrates how UIKit manages user interactions and view controller transitions.
