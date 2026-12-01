import SwiftUI

struct EmptyStateView: View {

    var body: some View {
        ZStack {
            Color(.systemBackground)

            VStack(spacing: 14) {
                Image(systemName: "book.closed")
                    .font(.system(size: 48))
                    .foregroundStyle(.secondary)

                Text("No Courses Available")
                    .font(.title3)
                    .fontWeight(.bold)

                Text("There are currently no courses to explore.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    EmptyStateView()
}
