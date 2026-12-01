
import SwiftUI

struct CourseRowView: View {

    let course: Course

    // Inefficient: a new DateFormatter is created
    // every time this property is evaluated.
    private var formattedDate: String {

        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none

        return formatter.string(from: course.publishedDate)
    }

    var body: some View {

        VStack(alignment: .leading, spacing: 8) {

            Text(course.title)
                .font(.headline)

            Text("Instructor: \(course.instructor)")
                .font(.subheadline)

            Text("Category: \(course.category)")
                .font(.caption)

            Text("Duration: \(course.duration) weeks")
                .font(.caption)

            Text("Published: \(formattedDate)")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 8)
    }
}
