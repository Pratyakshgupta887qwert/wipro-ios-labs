
import XCTest

final class RegistrationValidationUITests: XCTestCase {

    func testInvalidEmailShowsValidationError() throws {

        let app = XCUIApplication()
        app.launch()

        let nameField = app.textFields["registration.name"]
        let emailField = app.textFields["registration.email"]
        let phoneField = app.textFields["registration.phone"]

        let submitButton = app.buttons["registration.submit"]

        // Wait for the registration form.
        XCTAssertTrue(nameField.waitForExistence(timeout: 5))

        // Enter valid name.
        nameField.tap()
        nameField.typeText("Test User")

        // Enter invalid email.
        emailField.tap()
        emailField.typeText("invalid-email")

        // Enter valid phone number.
        phoneField.tap()
        phoneField.typeText("9876543210")

        // Dismiss the keyboard.
        let doneButton = app.buttons["Done"]

        if doneButton.waitForExistence(timeout: 2) {
            doneButton.tap()
        }

        // Submit the form.
        submitButton.tap()

        // Verify validation error.
        let errorMessage =
            app.staticTexts["registration.validationError"]

        XCTAssertTrue(
            errorMessage.waitForExistence(timeout: 5),
            "Invalid email should display a validation error."
        )

        // Verify that confirmation was not opened.
        XCTAssertFalse(
            app.staticTexts["registration.successTitle"].exists
        )
    }
}
