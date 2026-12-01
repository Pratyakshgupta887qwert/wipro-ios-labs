import SwiftUI

struct CourseSearchView: View {

    @State private var searchText = ""

    private let courses = Course.sampleCourses

    private var filteredCourses: [Course] {
        guard !searchText.isEmpty else {
            return courses
        }

        return courses.filter {
            $0.title.localizedCaseInsensitiveContains(searchText)
            || $0.category.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {

        List(filteredCourses) { course in

            NavigationLink(value: course) {

                VStack(alignment: .leading, spacing: 5) {

                    Text(course.title)
                        .font(.headline)

                    Text(course.category)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .searchable(
            text: $searchText,
            prompt: "Search courses"
        )
        .navigationTitle("Search Courses")
        .navigationDestination(for: Course.self) { course in
            CourseDetailView(course: course)
        }
        .overlay {
            if filteredCourses.isEmpty {
                ContentUnavailableView.search(
                    text: searchText
                )
            }
        }
    }
}

#Preview {
    NavigationStack {
        CourseSearchView()
    }
}
