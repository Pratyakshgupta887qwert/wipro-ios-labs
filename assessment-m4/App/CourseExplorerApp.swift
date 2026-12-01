import SwiftUI

@main
struct CourseExplorerApp: App {

    @State private var courseStore = CourseStore()

    var body: some Scene {
        WindowGroup {
            CourseListView()
                .environment(courseStore)
        }
    }
}
