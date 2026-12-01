import SwiftUI

struct CourseDetailView: View {

    let course: Course

    var body: some View {
        List {
            Section("Course Information") {
                detailRow("Title", value: course.title)
                detailRow("Category", value: course.category)
                detailRow("Duration", value: course.duration)
                detailRow("Instructor", value: course.instructor)
                detailRow("Status", value: course.status)
            }

            Section("Description") {
                Text(course.description)
                    .font(.body)
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("Course Details")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func detailRow(
        _ title: String,
        value: String
    ) -> some View {
        HStack {
            Text(title)
                .foregroundStyle(.secondary)

            Spacer()

            Text(value)
                .multilineTextAlignment(.trailing)
        }
    }
}

#Preview {
    NavigationStack {
        CourseDetailView(course: Course.sampleCourses[0])
    }
}
