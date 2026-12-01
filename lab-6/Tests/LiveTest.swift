import Foundation

@main
struct LiveTest {

    static func main() async {

        let service = UserService()

        print("Fetching users from API...\n")

        do {
            let users = try await service.fetchUsers()

            print("Total users: \(users.count)\n")

            for user in users {
                print("Name: \(user.name)")
                print("Email: \(user.email)")
                print("Company: \(user.company.name)")
                print("-------------------------")
            }

        } catch {
            print("Something went wrong: \(error)")
        }
    }
}
