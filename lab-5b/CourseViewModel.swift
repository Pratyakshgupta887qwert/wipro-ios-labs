
import Foundation
import Combine

enum CourseViewState {
    case idle
    case loading
    case success([Course])
    case empty
    case failure(String)
}

@MainActor
class CourseViewModel: ObservableObject {

    @Published var state: CourseViewState = .idle

    private let service = CourseService()
    private var fetchTask: Task<Void, Never>?

    func fetchCourses(mode: FetchMode = .success) {

        // Avoid starting another request while loading
        guard case .loading = state else {
            // Continue only if the state is not loading
            startFetching(mode: mode)
            return
        }
    }

    private func startFetching(mode: FetchMode) {

        state = .loading

        fetchTask = Task {
            do {
                let courses = try await service.fetchCourses(mode: mode)

                try Task.checkCancellation()

                if courses.isEmpty {
                    state = .empty
                } else {
                    state = .success(courses)
                }

                print("Courses fetched successfully.")

            } catch is CancellationError {
                state = .idle
                print("Fetching was cancelled.")

            } catch {
                state = .failure(error.localizedDescription)
                print("Error: \(error.localizedDescription)")
            }
        }
    }

    func cancelFetching() {
        fetchTask?.cancel()
    }

    func retry(mode: FetchMode = .success) {
        fetchCourses(mode: mode)
    }
}
