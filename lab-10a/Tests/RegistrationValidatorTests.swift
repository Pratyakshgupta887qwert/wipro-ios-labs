import XCTest
@testable import Lab10A

final class RegistrationValidatorTests: XCTestCase {

    func testValidRegistration() {
        let registration = Registration(
            name: "Pratyaksh Gupta",
            email: "pratyaksh@example.com",
            phone: "9876543210"
        )

        XCTAssertNoThrow(
            try RegistrationValidator.validate(registration)
        )
    }

    func testEmptyNameThrowsError() {
        let registration = Registration(
            name: "   ",
            email: "test@example.com",
            phone: "9876543210"
        )

        XCTAssertThrowsError(
            try RegistrationValidator.validate(registration)
        ) { error in
            XCTAssertEqual(error as? RegistrationError, .emptyName)
        }
    }

    func testInvalidEmailThrowsError() {
        let registration = Registration(
            name: "Test User",
            email: "invalid-email",
            phone: "9876543210"
        )

        XCTAssertThrowsError(
            try RegistrationValidator.validate(registration)
        ) { error in
            XCTAssertEqual(error as? RegistrationError, .invalidEmail)
        }
    }

    func testPhoneWithLessThanTenDigitsThrowsError() {
        let registration = Registration(
            name: "Test User",
            email: "test@example.com",
            phone: "12345"
        )

        XCTAssertThrowsError(
            try RegistrationValidator.validate(registration)
        ) { error in
            XCTAssertEqual(error as? RegistrationError, .invalidPhone)
        }
    }

    func testPhoneWithMoreThanTenDigitsThrowsError() {
        let registration = Registration(
            name: "Test User",
            email: "test@example.com",
            phone: "123456789012"
        )

        XCTAssertThrowsError(
            try RegistrationValidator.validate(registration)
        ) { error in
            XCTAssertEqual(error as? RegistrationError, .invalidPhone)
        }
    }

    func testPhoneWithFormattingCharactersIsAccepted() {
        let registration = Registration(
            name: "Test User",
            email: "test@example.com",
            phone: "98765-43210"
        )

        XCTAssertNoThrow(
            try RegistrationValidator.validate(registration)
        )
    }
}
