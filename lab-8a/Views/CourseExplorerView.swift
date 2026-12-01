import SwiftUI

struct CourseExplorerView: View {

    @State private var courses = Course.sampleCourses

    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()

                if courses.isEmpty {
                    EmptyStateView()
                } else {
                    courseList
                }
            }
            .navigationTitle("Course Explorer")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        courses = []
                    } label: {
                        Image(systemName: "trash")
                    }
                    .accessibilityLabel("Clear all courses")
                }

                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        courses = Course.sampleCourses
                    } label: {
                        Image(systemName: "arrow.counterclockwise")
                    }
                    .accessibilityLabel("Restore sample courses")
                }
            }
        }
    }

    private var courseList: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                headerView

                Text("Explore Courses")
                    .font(.title2)
                    .fontWeight(.bold)

                ForEach(courses) { course in
                    NavigationLink {
                        CourseDetailView(course: course)
                    } label: {
                        CourseCardView(
                            title: course.title,
                            subtitle: course.subtitle,
                            category: course.category,
                            status: course.status
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
        }
    }

    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text("Learn Something New")
                    .font(.title2)
                    .fontWeight(.bold)

                Text("Find your next learning opportunity.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Image(systemName: "graduationcap.fill")
                .font(.system(size: 34))
                .foregroundStyle(.blue)
        }
        .padding(.vertical, 10)
    }
}

#Preview {
    CourseExplorerView()
}
