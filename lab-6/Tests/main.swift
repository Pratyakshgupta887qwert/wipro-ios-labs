import Foundation

#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

struct MockUserClient: UserDataLoading {

    let responseData: Data
    let statusCode: Int
    let shouldFail: Bool
    let invalidResponse: Bool

    func data(for request: URLRequest) async throws -> (Data, URLResponse) {

        if shouldFail {
            throw URLError(.notConnectedToInternet)
        }

        if invalidResponse {
            return (responseData, URLResponse())
        }

        let response = HTTPURLResponse(
            url: request.url!,
            statusCode: statusCode,
            httpVersion: nil,
            headerFields: nil
        )!

        return (responseData, response)
    }
}

@main
struct Lab6Tests {

    static func main() async {

        print("Starting Lab 6 tests...\n")

        // Sample JSON response
        let validJSON = """
        [
            {
                "id": 1,
                "name": "Alex",
                "username": "alex123",
                "email": "alex@example.com",
                "phone": "123456789",
                "website": "example.com",
                "address": {
                    "street": "Main Street",
                    "suite": "Apt 1",
                    "city": "Delhi",
                    "zipcode": "110001"
                },
                "company": {
                    "name": "ABC Company"
                }
            }
        ]
        """.data(using: .utf8)!

        // Test 1: Successful response
        do {
            let client = MockUserClient(
                responseData: validJSON,
                statusCode: 200,
                shouldFail: false,
                invalidResponse: false
            )

            let service = UserService(client: client)
            let users = try await service.fetchUsers()

            assert(users.count == 1)
            assert(users[0].name == "Alex")

            print("Test 1 passed: Successful JSON decoding")

        } catch {
            fatalError("Test 1 failed: \(error)")
        }

        // Test 2: HTTP error
        do {
            let client = MockUserClient(
                responseData: validJSON,
                statusCode: 500,
                shouldFail: false,
                invalidResponse: false
            )

            let service = UserService(client: client)
            _ = try await service.fetchUsers()

            fatalError("Test 2 failed")

        } catch UserServiceError.serverError(let code) {
            assert(code == 500)
            print("Test 2 passed: HTTP error handled")
        } catch {
            fatalError("Test 2 failed: \(error)")
        }

        // Test 3: Invalid URL
        do {
            let client = MockUserClient(
                responseData: validJSON,
                statusCode: 200,
                shouldFail: false,
                invalidResponse: false
            )

            let service = UserService(
                baseURL: "not a valid URL %%%",
                client: client
            )

            _ = try await service.fetchUsers()

            fatalError("Test 3 failed")

        } catch UserServiceError.invalidURL {
            print("Test 3 passed: Invalid URL handled")
        } catch {
            fatalError("Test 3 failed: \(error)")
        }

        // Test 4: Invalid JSON
        do {
            let badJSON = Data("This is not JSON".utf8)

            let client = MockUserClient(
                responseData: badJSON,
                statusCode: 200,
                shouldFail: false,
                invalidResponse: false
            )

            let service = UserService(client: client)
            _ = try await service.fetchUsers()

            fatalError("Test 4 failed")

        } catch UserServiceError.decodingFailed {
            print("Test 4 passed: Decoding failure handled")
        } catch {
            fatalError("Test 4 failed: \(error)")
        }

        // Test 5: Empty results
        do {
            let emptyJSON = Data("[]".utf8)

            let client = MockUserClient(
                responseData: emptyJSON,
                statusCode: 200,
                shouldFail: false,
                invalidResponse: false
            )

            let service = UserService(client: client)
            let users = try await service.fetchUsers()

            assert(users.isEmpty)
            print("Test 5 passed: Empty results handled")

        } catch {
            fatalError("Test 5 failed: \(error)")
        }

        // Test 6: Network failure
        do {
            let client = MockUserClient(
                responseData: validJSON,
                statusCode: 200,
                shouldFail: true,
                invalidResponse: false
            )

            let service = UserService(client: client)
            _ = try await service.fetchUsers()

            fatalError("Test 6 failed")

        } catch {
            print("Test 6 passed: Network failure handled")
        }

        // Test 7: Invalid HTTP response
        do {
            let client = MockUserClient(
                responseData: validJSON,
                statusCode: 200,
                shouldFail: false,
                invalidResponse: true
            )

            let service = UserService(client: client)
            _ = try await service.fetchUsers()

            fatalError("Test 7 failed")

        } catch UserServiceError.invalidResponse {
            print("Test 7 passed: Invalid response handled")
        } catch {
            fatalError("Test 7 failed: \(error)")
        }

        print("\nAll 7 tests passed!")
    }
}
