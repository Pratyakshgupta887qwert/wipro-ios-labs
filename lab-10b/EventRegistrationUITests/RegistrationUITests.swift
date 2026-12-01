
import XCTest

final class RegistrationUITests: XCTestCase {

    func testUserCanSubmitRegistration() throws {

        let app = XCUIApplication()
        app.launch()

        let nameField = app.textFields["registration.name"]
        let emailField = app.textFields["registration.email"]
        let phoneField = app.textFields["registration.phone"]

        let submitButton = app.buttons["registration.submit"]

        // Verify that the form has loaded.
        XCTAssertTrue(
            nameField.waitForExistence(timeout: 5),
            "Name field should be visible."
        )

        XCTAssertTrue(emailField.exists)
        XCTAssertTrue(phoneField.exists)
        XCTAssertTrue(submitButton.exists)

        // Enter name.
        nameField.tap()
        nameField.typeText("Pratyaksh Gupta")

        // Enter email.
        emailField.tap()
        emailField.typeText("pratyaksh@example.com")

        // Enter phone number.
        phoneField.tap()
        phoneField.typeText("9876543210")

        // Dismiss the number keyboard.
        let doneButton = app.buttons["Done"]

        if doneButton.waitForExistence(timeout: 2) {
            doneButton.tap()
        }

        // Submit the registration.
        XCTAssertTrue(submitButton.waitForExistence(timeout: 5))
        submitButton.tap()

        // Verify the confirmation screen.
        let successMessage =
            app.staticTexts["registration.successTitle"]

        XCTAssertTrue(
            successMessage.waitForExistence(timeout: 5),
            "Registration confirmation should be displayed."
        )
    }
}
