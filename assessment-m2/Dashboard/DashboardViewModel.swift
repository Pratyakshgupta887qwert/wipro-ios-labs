import Foundation

#if canImport(Combine)
import Combine
#endif

@MainActor
final class DashboardViewModel {

    #if canImport(Combine)
    @Published private(set) var state: DashboardState = .idle
    #else
    private(set) var state: DashboardState = .idle
    #endif

    private let service = DashboardService()
    private var fetchTask: Task<Void, Never>?

    func loadDashboard(mode: FetchMode = .success) {

        if case .loading = state {
            return
        }

        state = .loading

        fetchTask = Task {
            do {
                let result = try await service.fetchDashboard(mode: mode)

                try Task.checkCancellation()

                state = .success(result)

            } catch is CancellationError {

                state = .cancelled

            } catch {

                if Task.isCancelled {
                    state = .cancelled
                } else {
                    state = .error(error.localizedDescription)
                }
            }
        }
    }

    func cancelLoading() {
        fetchTask?.cancel()
        state = .cancelled
    }
}

#if canImport(Combine)
extension DashboardViewModel: ObservableObject {}
#endif
