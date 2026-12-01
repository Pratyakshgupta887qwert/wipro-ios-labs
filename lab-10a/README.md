# Lab 10A — XCTest Unit Tests

## Objective
Write automated unit tests for Swift application logic independently of the user interface.

## Framework
XCTest

## Project Structure

- Sources: Application logic.
- Tests: Automated unit tests.
- Package.swift: Swift Package Manager configuration.

## Test Suites

### 1. GradeCalculatorTests
Tests grade calculation for:
- High marks.
- Grade boundaries.
- Maximum marks.
- Zero marks.
- Negative marks.
- Marks above 100.

### 2. RegistrationValidatorTests
Tests registration validation for:
- Valid registration.
- Empty name.
- Invalid email.
- Phone number shorter than 10 digits.
- Phone number longer than 10 digits.
- Phone number with formatting characters.

### 3. TaskListViewModelTests
Tests ViewModel operations for:
- Adding tasks.
- Rejecting empty tasks.
- Completing tasks.
- Deleting tasks.
- Filtering completed tasks.
- Handling unknown task IDs.

## Test Coverage

Total test methods: 21

- Grade calculation: 9
- Form validation: 6
- ViewModel operations: 6

## Test Execution

Run the following commands:

```bash
swift build
swift test
```

Run an individual suite:

```bash
swift test --filter GradeCalculatorTests
```

## Testing Concepts

- XCTAssertEqual
- XCTAssertTrue
- XCTAssertFalse
- XCTAssertNoThrow
- XCTAssertThrowsError
- setUp()
- tearDown()
- @testable import

## Test Data
Tests use local sample data and do not depend on live APIs or external services.

## Platform
Swift 6 / XCTest / Swift Package Manager

## Result
All 21 unit tests should pass with zero failures.
