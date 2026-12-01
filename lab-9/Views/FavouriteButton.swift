import SwiftUI

struct FavouriteButton: View {

    @Binding var isFavourite: Bool

    var body: some View {
        Button {
            isFavourite.toggle()
        } label: {
            Image(systemName: isFavourite ? "heart.fill" : "heart")
                .foregroundStyle(isFavourite ? .red : .gray)
                .font(.title2)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(
            isFavourite ? "Remove favourite" : "Add favourite"
        )
    }
}
