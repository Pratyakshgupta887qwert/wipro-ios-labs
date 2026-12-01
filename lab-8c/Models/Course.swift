import Foundation

struct Course: Identifiable, Hashable {
    let id: Int
    let title: String
    let category: String
    let instructor: String
    let duration: String
    let description: String

    var isFavourite: Bool

    static let sampleCourses = [
        Course(
            id: 1,
            title: "Swift Programming",
            category: "iOS Development",
            instructor: "John Smith",
            duration: "6 Weeks",
            description: "Learn Swift fundamentals and build applications.",
            isFavourite: false
        ),
        Course(
            id: 2,
            title: "UI Design",
            category: "Design",
            instructor: "Sarah Lee",
            duration: "4 Weeks",
            description: "Learn interface design and user experience.",
            isFavourite: false
        ),
        Course(
            id: 3,
            title: "Python Programming",
            category: "Programming",
            instructor: "David Brown",
            duration: "8 Weeks",
            description: "Learn Python programming from the basics.",
            isFavourite: false
        ),
        Course(
            id: 4,
            title: "Machine Learning",
            category: "Artificial Intelligence",
            instructor: "Emily Davis",
            duration: "10 Weeks",
            description: "Understand machine learning concepts and models.",
            isFavourite: false
        )
    ]
}
