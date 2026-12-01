import Foundation

enum GradeError: Error {
    case invalidMarks
}

struct GradeCalculator {

    static func calculateGrade(marks: Int) throws -> String {

        guard (0...100).contains(marks) else {
            throw GradeError.invalidMarks
        }

        switch marks {
        case 90...100:
            return "A"

        case 80..<90:
            return "B"

        case 70..<80:
            return "C"

        case 60..<70:
            return "D"

        default:
            return "F"
        }
    }
}
