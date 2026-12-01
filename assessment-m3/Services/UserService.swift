import Foundation

#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

enum UserServiceError: Error, LocalizedError {
    case invalidURL
    case invalidResponse
    case serverError(Int)
    case decodingFailed

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid API URL."
        case .invalidResponse:
            return "Invalid server response."
        case .serverError(let code):
            return "Server error: \(code)"
        case .decodingFailed:
            return "Unable to decode user data."
        }
    }
}

struct UserService {

    private let urlString =
        "https://jsonplaceholder.typicode.com/users"

    func fetchUsers() async throws -> [User] {

        guard let url = URL(string: urlString) else {
            throw UserServiceError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(
            from: url
        )

        guard let httpResponse = response as? HTTPURLResponse else {
            throw UserServiceError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw UserServiceError.serverError(
                httpResponse.statusCode
            )
        }

        do {
            let users = try JSONDecoder().decode(
                [User].self,
                from: data
            )

            return users

        } catch {
            throw UserServiceError.decodingFailed
        }
    }
}
