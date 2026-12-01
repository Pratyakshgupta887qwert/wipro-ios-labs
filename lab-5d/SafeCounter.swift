
import Foundation

// Actor protects shared mutable data
actor SafeCounter {

    private var count = 0

    func increment() {
        count += 1
    }

    func getCount() -> Int {
        return count
    }
}
