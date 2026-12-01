
import Foundation

// Course details
struct Course: Sendable {
    let id: Int
    let name: String
    let duration: String
}

// Error for failed requests
enum CourseError: Error {
    case courseNotFound
}

// Result of one course request
struct CourseResult {
    let courseID: Int
    let course: Course?
    let message: String
}

// Simulate fetching one course
func fetchCourse(id: Int) async throws -> Course {

    print("Starting request for course \(id)")

    // Different delay for each course
    let delay = UInt64(id % 3 + 1) * 1_000_000_000

    try await Task.sleep(nanoseconds: delay)

    // Simulate one failed request
    if id == 103 {
        throw CourseError.courseNotFound
    }

    try Task.checkCancellation()

    print("Finished request for course \(id)")

    return Course(
        id: id,
        name: "Course \(id)",
        duration: "4 Weeks"
    )
}

// 1. Sequential fetching
func fetchSequentially(ids: [Int]) async -> [CourseResult] {

    print("\nStarting sequential fetching")

    let startTime = Date()
    var results: [CourseResult] = []

    for id in ids {
        do {
            let course = try await fetchCourse(id: id)

            results.append(
                CourseResult(
                    courseID: id,
                    course: course,
                    message: "Success"
                )
            )

        } catch {
            results.append(
                CourseResult(
                    courseID: id,
                    course: nil,
                    message: "Failed to fetch course \(id)"
                )
            )
        }
    }

    let elapsed = Date().timeIntervalSince(startTime)

    print("Sequential time: \(elapsed) seconds")

    return results
}

// 2. Concurrent fetching using Task Group
func fetchConcurrently(ids: [Int]) async -> [CourseResult] {

    print("\nStarting concurrent fetching")

    let startTime = Date()

    let results = await withTaskGroup(
        of: CourseResult.self,
        returning: [CourseResult].self
    ) { group in

        // Start all requests
        for id in ids {
            group.addTask {
                do {
                    let course = try await fetchCourse(id: id)

                    return CourseResult(
                        courseID: id,
                        course: course,
                        message: "Success"
                    )

                } catch is CancellationError {
                    return CourseResult(
                        courseID: id,
                        course: nil,
                        message: "Request cancelled"
                    )

                } catch {
                    return CourseResult(
                        courseID: id,
                        course: nil,
                        message: "Failed to fetch course \(id)"
                    )
                }
            }
        }

        // Collect all results
        var collectedResults: [CourseResult] = []

        for await result in group {
            collectedResults.append(result)
        }

        return collectedResults
    }

    let elapsed = Date().timeIntervalSince(startTime)

    print("Concurrent time: \(elapsed) seconds")

    return results.sorted { $0.courseID < $1.courseID }
}

// Display results
func showResults(_ results: [CourseResult]) {

    print("\n------ COURSE RESULTS ------")

    for result in results {

        if let course = result.course {
            print("\(course.id): \(course.name) - \(course.duration)")
        } else {
            print("\(result.courseID): \(result.message)")
        }
    }
}

// Main program
@main
struct Main {

    static func main() async {

        let courseIDs = [101, 102, 103, 104, 105]

        // Sequential execution
        let sequentialResults = await fetchSequentially(ids: courseIDs)
        showResults(sequentialResults)

        // Concurrent execution
        let concurrentResults = await fetchConcurrently(ids: courseIDs)
        showResults(concurrentResults)

        print("\nTask Group execution completed.")
    }
}
