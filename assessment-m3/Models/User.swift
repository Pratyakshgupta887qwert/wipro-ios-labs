import Foundation

struct User: Codable, Identifiable {
    let id: Int
    let name: String
    let username: String
    let email: String
    let phone: String
    let website: String
    let company: Company
    let address: Address
}

struct Company: Codable {
    let name: String
}

struct Address: Codable {
    let street: String
    let city: String
    let zipcode: String
}
