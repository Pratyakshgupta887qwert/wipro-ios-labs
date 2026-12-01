
import Foundation

// Unsafe counter
class UnsafeCounter {
    var count = 0

    func increment() {
        count += 1
    }
}

// Run multiple tasks together
@main
struct Main {

    static func main() async {

        let counter = UnsafeCounter()

        print("Starting unsafe counter")

        await withTaskGroup(of: Void.self) { group in

            for _ in 1...1000 {
                group.addTask {
                    for _ in 1...100 {
                        counter.increment()
                    }
                }
            }
        }

        print("Unsafe counter result: \(counter.count)")
        print("Expected result: 100000")
    }
}
