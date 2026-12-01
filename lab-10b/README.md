# Lab 10B – UI Automation with XCUITest

## Objective
Automate the Event Registration app's main user journey using XCUITest.

## Technologies Used
- Swift
- SwiftUI
- XCTest
- XCUITest
- Xcode
- iOS Simulator

## Application Features
- Registration form with name, email and phone number.
- Event selection using Picker.
- Online attendance and update preferences.
- Input validation.
- Registration confirmation screen.

## UI Test Cases

### Test 1: Successful Registration
1. Launch the application.
2. Enter the user's name.
3. Enter a valid email address.
4. Enter a valid phone number.
5. Submit the form.
6. Verify that the registration confirmation appears.

### Test 2: Invalid Email Validation
1. Launch the application.
2. Enter a valid name.
3. Enter an invalid email address.
4. Enter a valid phone number.
5. Submit the form.
6. Verify that the validation error appears.

## Accessibility Identifiers
Accessibility identifiers are used to locate interface elements reliably.

Examples:
- `registration.name`
- `registration.email`
- `registration.phone`
- `registration.submit`
- `registration.validationError`
- `registration.successTitle`

## Unit Testing vs UI Testing

**Unit Testing:** Tests individual functions or components independently, such as email validation.

**UI Testing:** Tests the application's interface and user interactions, such as filling out a form and submitting it.

## Synchronization
The tests use `waitForExistence(timeout:)` to wait for UI elements instead of unnecessary fixed delays.

## Execution
1. Open the project in Xcode.
2. Select an iOS Simulator.
3. Run the UI tests using Cmd + U.
4. Verify the results in the Xcode Test Navigator.

## Result
Two UI automation test cases were implemented:
- Successful registration.
- Invalid email validation.

The tests should be executed on an iOS Simulator using Xcode.
