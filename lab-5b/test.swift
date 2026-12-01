
import Foundation

@main
struct TestApp {

    static func main() async {

        let service = CourseService()

        do {
            print("Testing success state")

            let courses = try await service.fetchCourses(mode: .success)

            if courses.isEmpty {
                print("No courses found")
            } else {
                for course in courses {
                    print(course.name)
                }
            }

            print("\nTesting empty state")

            let emptyCourses = try await service.fetchCourses(mode: .empty)
            print("Number of courses: \(emptyCourses.count)")

            print("\nTesting failure state")

            do {
                _ = try await service.fetchCourses(mode: .failure)
            } catch {
                print(error.localizedDescription)
            }

            print("\nTesting cancellation")

            let task = Task {
                try await service.fetchCourses(mode: .success)
            }

            task.cancel()

            do {
                _ = try await task.value
            } catch {
                print("Task cancelled successfully.")
            }

        } catch {
            print("Error: \(error)")
        }
    }
}
