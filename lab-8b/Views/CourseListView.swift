import SwiftUI

struct CourseListView: View {

    @State private var navigationPath: [Course] = []

    private let courses = Course.sampleCourses

    var body: some View {

        NavigationStack(path: $navigationPath) {

            List(courses) { course in

                NavigationLink(value: course) {
                    courseRow(course)
                }
            }
            .navigationTitle("Course Explorer")
            .navigationDestination(for: Course.self) { course in
                CourseDetailView(course: course)
            }
            .toolbar {

                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        CourseSearchView()
                    } label: {
                        Image(systemName: "magnifyingglass")
                    }
                    .accessibilityLabel("Search courses")
                }

                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        navigationPath.removeAll()
                    } label: {
                        Image(systemName: "house")
                    }
                    .accessibilityLabel("Go to course home")
                }
            }
        }
    }

    private func courseRow(_ course: Course) -> some View {

        VStack(alignment: .leading, spacing: 6) {

            Text(course.title)
                .font(.headline)

            Text(course.category)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text(course.duration)
                .font(.caption)
                .foregroundStyle(.blue)
        }
        .padding(.vertical, 6)
    }
}

#Preview {
    CourseListView()
}
