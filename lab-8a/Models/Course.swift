import Foundation

struct Course: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let category: String
    let duration: String
    let instructor: String
    let description: String
    let status: String

    static let sampleCourses = [
        Course(
            title: "Swift Programming",
            subtitle: "Learn iOS development",
            category: "iOS",
            duration: "6 Weeks",
            instructor: "John Smith",
            description: "Learn Swift fundamentals, object-oriented programming, and app development.",
            status: "Available"
        ),

        Course(
            title: "Python Development",
            subtitle: "Start with Python",
            category: "Programming",
            duration: "8 Weeks",
            instructor: "Alex Brown",
            description: "Understand Python syntax, functions, collections, and practical projects.",
            status: "Available"
        ),

        Course(
            title: "Machine Learning",
            subtitle: "Explore artificial intelligence",
            category: "AI & ML",
            duration: "10 Weeks",
            instructor: "David Wilson",
            description: "Learn machine learning algorithms, model training, and data processing.",
            status: "Coming Soon"
        ),

        Course(
            title: "Web Development",
            subtitle: "Build modern websites",
            category: "Web",
            duration: "7 Weeks",
            instructor: "Emma Davis",
            description: "Learn HTML, CSS, JavaScript, and responsive web development.",
            status: "Available"
        )
    ]
}
