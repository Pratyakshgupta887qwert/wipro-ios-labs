import SwiftUI

struct CourseCardView: View {

    let title: String
    let subtitle: String
    let category: String
    let status: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            HStack {
                CategoryLabelView(category: category)

                Spacer()

                Text(status)
                    .font(.caption)
                    .foregroundStyle(
                        status == "Available" ? .green : .orange
                    )
            }

            Text(title)
                .font(.headline)
                .foregroundStyle(.primary)

            Text(subtitle)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    CourseCardView(
        title: "Swift Programming",
        subtitle: "Learn iOS development",
        category: "iOS",
        status: "Available"
    )
    .padding()
}
