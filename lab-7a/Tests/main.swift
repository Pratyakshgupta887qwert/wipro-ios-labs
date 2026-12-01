import Foundation

@main
struct ProfileTests {

    static func main() {

        print("Starting Profile Form Tests...\n")

        // Test 1: Valid profile
        let result1 = ProfileValidator.validate(
            name: "Pratyaksh",
            email: "pratyaksh@example.com",
            course: "Computer Science"
        )

        assert(result1 == nil)
        print("Test 1 passed: Valid profile")

        // Test 2: Empty name
        let result2 = ProfileValidator.validate(
            name: "",
            email: "test@example.com",
            course: "Computer Science"
        )

        assert(result2 == .emptyName)
        print("Test 2 passed: Empty name rejected")

        // Test 3: Invalid email
        let result3 = ProfileValidator.validate(
            name: "Alex",
            email: "invalid-email",
            course: "Computer Science"
        )

        assert(result3 == .invalidEmail)
        print("Test 3 passed: Invalid email rejected")

        // Test 4: Empty course
        let result4 = ProfileValidator.validate(
            name: "Alex",
            email: "alex@example.com",
            course: ""
        )

        assert(result4 == .emptyCourse)
        print("Test 4 passed: Empty course rejected")

        // Test 5: Whitespace-only name
        let result5 = ProfileValidator.validate(
            name: "   ",
            email: "alex@example.com",
            course: "Computer Science"
        )

        assert(result5 == .emptyName)
        print("Test 5 passed: Whitespace-only name rejected")

        // Test 6: Email without domain extension
        let result6 = ProfileValidator.validate(
            name: "Alex",
            email: "alex@example",
            course: "Computer Science"
        )

        assert(result6 == .invalidEmail)
        print("Test 6 passed: Invalid domain rejected")

        print("\nAll 6 tests passed!")
    }
}
