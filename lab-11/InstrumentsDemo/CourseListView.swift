
import SwiftUI

struct CourseListView: View {

    private let courses = CourseData.generateCourses(count: 1000)

    var body: some View {

        NavigationStack {

            List(courses) { course in
                CourseRowView(course: course)
            }
            .listStyle(.plain)
            .navigationTitle("Course Explorer")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Text("\(courses.count) Courses")
                        .font(.caption)
                }
            }
        }
    }
}
