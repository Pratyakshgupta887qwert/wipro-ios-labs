import SwiftUI

struct CategoryLabelView: View {

    let category: String

    var body: some View {
        Text(category)
            .font(.caption)
            .fontWeight(.semibold)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Color.blue.opacity(0.12))
            .foregroundStyle(.blue)
            .clipShape(Capsule())
    }
}

#Preview {
    CategoryLabelView(category: "iOS Development")
        .padding()
}
