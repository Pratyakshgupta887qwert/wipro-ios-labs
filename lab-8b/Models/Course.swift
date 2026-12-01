import Foundation

struct Course: Identifiable, Hashable {

    let id: Int
    let title: String
    let category: String
    let instructor: String
    let duration: String
    let description: String

    static let sampleCourses = [
        Course(
            id: 1,
            title: "Swift Programming",
            category: "iOS",
            instructor: "John Smith",
            duration: "6 Weeks",
            description: "Learn Swift programming and iOS app development."
        ),

        Course(
            id: 2,
            title: "Python Development",
            category: "Programming",
            instructor: "Alex Brown",
            duration: "8 Weeks",
            description: "Learn Python programming and build practical applications."
        ),

        Course(
            id: 3,
            title: "Machine Learning",
            category: "AI & ML",
            instructor: "David Wilson",
            duration: "10 Weeks",
            description: "Explore machine learning algorithms and artificial intelligence."
        ),

        Course(
            id: 4,
            title: "Web Development",
            category: "Web",
            instructor: "Emma Davis",
            duration: "7 Weeks",
            description: "Build responsive websites using modern web technologies."
        )
    ]
}
