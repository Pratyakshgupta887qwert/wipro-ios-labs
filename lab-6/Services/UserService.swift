import Foundation

#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

enum UserServiceError: Error {
    case invalidURL
    case invalidResponse
    case serverError(Int)
    case decodingFailed
}

protocol UserDataLoading: Sendable {
    func data(for request: URLRequest) async throws -> (Data, URLResponse)
}

extension URLSession: UserDataLoading {}

struct UserService {

    private let baseURL = "https://jsonplaceholder.typicode.com"
    private let client: any UserDataLoading

    init(client: any UserDataLoading = URLSession.shared) {
        self.client = client
    }

    func fetchUsers() async throws -> [User] {

        // Create URL using URLComponents.
        guard var components = URLComponents(string: baseURL) else {
            throw UserServiceError.invalidURL
        }

        components.path = "/users"

        guard let url = components.url else {
            throw UserServiceError.invalidURL
        }

        // Create request.
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.timeoutInterval = 15

        // Send request.
        let (data, response) = try await client.data(for: request)

        // Check HTTP response.
        guard let httpResponse = response as? HTTPURLResponse else {
            throw UserServiceError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw UserServiceError.serverError(httpResponse.statusCode)
        }

        // Decode JSON.
        do {
            return try JSONDecoder().decode([User].self, from: data)
        } catch {
            throw UserServiceError.decodingFailed
        }
    }
}
