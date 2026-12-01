import Foundation

#if canImport(Combine)
import Combine
#endif

enum UserViewState {
    case idle
    case loading
    case success([User])
    case empty
    case error(String)
}

@MainActor
final class UserViewModel {

    #if canImport(Combine)
    @Published private(set) var state: UserViewState = .idle
    #else
    private(set) var state: UserViewState = .idle
    #endif

    private let service: UserService

    init(service: UserService = UserService()) {
        self.service = service
    }

    func fetchUsers() async {

        state = .loading

        do {
            let users = try await service.fetchUsers()

            if users.isEmpty {
                state = .empty
            } else {
                state = .success(users)
            }

        } catch {
            state = .error(errorMessage(error))
        }
    }

    private func errorMessage(_ error: Error) -> String {

        if let serviceError = error as? UserServiceError {

            switch serviceError {
            case .invalidURL:
                return "Invalid API URL"

            case .invalidResponse:
                return "Invalid server response"

            case .serverError(let code):
                return "Server error: HTTP \(code)"

            case .decodingFailed:
                return "Unable to decode server data"
            }
        }

        return "Network error: \(error.localizedDescription)"
    }
}

#if canImport(Combine)
extension UserViewModel: ObservableObject {}
#endif
