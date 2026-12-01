# Lab 6 — Build a Network-Driven Directory

## Objective

Build a Swift application that fetches JSON data from a public API,
decodes it into Swift models, and displays the results safely.

## API Used

JSONPlaceholder

Endpoint:
https://jsonplaceholder.typicode.com/users

This public testing API returns sample user information in JSON format.
No API key is required.

## Project Structure

- Models: User, Address and Company Codable models.
- Services: UserService handles HTTP requests and JSON decoding.
- ViewModels: UserViewModel manages application states.
- Views: UserListView and UserDetailView display the directory.
- App: SwiftUI application entry point.
- Tests: Mock network tests and live API test.

## Features

1. Fetch users using URLSession and async/await.
2. Build requests using URLComponents and URLRequest.
3. Decode JSON using JSONDecoder.
4. Display users in a SwiftUI list.
5. Navigate to individual user details.
6. Handle invalid URLs and HTTP errors.
7. Handle invalid JSON and network failures.
8. Display loading, success, empty and error states.
9. Provide retry functionality.
10. Separate networking logic from the UI.

## Test Cases

Seven test cases are included:

1. Successful JSON decoding.
2. Non-success HTTP status.
3. Invalid URL.
4. Invalid JSON response.
5. Empty API response.
6. Network failure.
7. Invalid HTTP response.

## Running Tests in GitHub Codespaces

Compile and run the mock tests:

    swiftc -swift-version 6 Models/User.swift Services/UserService.swift Tests/main.swift -o Lab6Tests

    ./Lab6Tests

Run the live API test:

    swiftc -swift-version 6 Models/User.swift Services/UserService.swift Tests/LiveTest.swift -o LiveTest

    ./LiveTest

## Screenshots

Add screenshots of:

- Successful user directory.
- User detail screen.
- Error state with retry button.

Screenshots should be captured from the running application in Xcode.

## Optional Extension

Local search can filter downloaded users without making additional API requests.

For larger datasets, pagination, caching, request cancellation and debouncing can help reduce unnecessary network requests.

## Platform Note

Foundation networking and command-line tests can run in GitHub Codespaces.

The SwiftUI application requires macOS and Xcode.

## Conclusion

This project demonstrates API integration, JSON decoding, asynchronous networking, error handling, MVVM separation and safe presentation of network-driven data.
