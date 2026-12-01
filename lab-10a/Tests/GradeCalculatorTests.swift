import XCTest

final class GradeCalculatorTests: XCTestCase {

    func testGradeAForHighMarks() throws {
        let result = try GradeCalculator.calculateGrade(marks: 95)
        XCTAssertEqual(result, "A")
    }

    func testGradeBAtBoundary() throws {
        let result = try GradeCalculator.calculateGrade(marks: 80)
        XCTAssertEqual(result, "B")
    }

    func testGradeCAtBoundary() throws {
        let result = try GradeCalculator.calculateGrade(marks: 70)
        XCTAssertEqual(result, "C")
    }

    func testGradeDAtBoundary() throws {
        let result = try GradeCalculator.calculateGrade(marks: 60)
        XCTAssertEqual(result, "D")
    }

    func testGradeFForLowMarks() throws {
        let result = try GradeCalculator.calculateGrade(marks: 30)
        XCTAssertEqual(result, "F")
    }

    func testGradeAForMaximumMarks() throws {
        let result = try GradeCalculator.calculateGrade(marks: 100)
        XCTAssertEqual(result, "A")
    }

    func testZeroMarksReturnsF() throws {
        let result = try GradeCalculator.calculateGrade(marks: 0)
        XCTAssertEqual(result, "F")
    }

    func testNegativeMarksThrowsError() {
        XCTAssertThrowsError(
            try GradeCalculator.calculateGrade(marks: -1)
        )
    }

    func testMarksAbove100ThrowsError() {
        XCTAssertThrowsError(
            try GradeCalculator.calculateGrade(marks: 101)
        )
    }
}
