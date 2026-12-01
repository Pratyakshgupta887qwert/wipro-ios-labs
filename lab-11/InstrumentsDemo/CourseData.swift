
import Foundation

struct CourseData {

    static func generateCourses(count: Int = 1000) -> [Course] {

        let categories = [
            "iOS Development",
            "Web Development",
            "Artificial Intelligence",
            "Cloud Computing",
            "Cyber Security"
        ]

        let instructors = [
            "Alex Morgan",
            "John Smith",
            "Sarah Wilson",
            "David Brown",
            "Emily Johnson"
        ]

        let calendar = Calendar.current

        return (1...count).map { index in

            let date = calendar.date(
                byAdding: .day,
                value: -index,
                to: Date()
            ) ?? Date()

            return Course(
                id: index,
                title: "Course \(index)",
                instructor: instructors[index % instructors.count],
                category: categories[index % categories.count],
                duration: (index % 20) + 1,
                publishedDate: date
            )
        }
    }
}
