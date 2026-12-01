import SwiftUI

struct CourseDetailView: View {

    let course: Course

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 18) {

                Image(systemName: "book.closed.fill")
                    .font(.system(size: 55))
                    .foregroundStyle(.blue)
                    .frame(maxWidth: .infinity)
                    .padding()

                Text(course.title)
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text(course.category)
                    .font(.headline)
                    .foregroundStyle(.blue)

                Divider()

                detailRow(
                    title: "Instructor",
                    value: course.instructor
                )

                detailRow(
                    title: "Duration",
                    value: course.duration
                )

                Text("About this course")
                    .font(.title3)
                    .fontWeight(.bold)

                Text(course.description)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
        .navigationTitle("Course Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                ShareLink(item: course.title) {
                    Image(systemName: "square.and.arrow.up")
                }
            }
        }
    }

    private func detailRow(
        title: String,
        value: String
    ) -> some View {

        HStack {
            Text(title)
                .foregroundStyle(.secondary)

            Spacer()

            Text(value)
                .fontWeight(.medium)
        }
    }
}

#Preview {
    NavigationStack {
        CourseDetailView(course: Course.sampleCourses[0])
    }
}
