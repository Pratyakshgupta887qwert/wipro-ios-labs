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
            description: "Learn Swift and build iOS applications.",
            isFavourite: false
        ),
        Course(
            id: 2,
            title: "Web Development",
            category: "Development",
            instructor: "Sarah Lee",
            duration: "8 Weeks",
            description: "Learn frontend and backend web development.",
            isFavourite: false
        ),
        Course(
            id: 3,
            title: "Machine Learning",
            category: "Artificial Intelligence",
            instructor: "David Brown",
            duration: "10 Weeks",
            description: "Explore machine learning algorithms and models.",
            isFavourite: false
        ),
        Course(
            id: 4,
            title: "Cyber Security",
            category: "Security",
            instructor: "Emily Davis",
            duration: "5 Weeks",
            description: "Understand security fundamentals and threats.",
            isFavourite: false
        )
    ]
}
