import SwiftUI

struct CourseListView: View {
    @Environment(CourseStore.self) private var store

    @State private var searchText = ""
    @State private var showFavouritesOnly = false

    private var displayedCourses: [Course] {
        var result = showFavouritesOnly
            ? store.favouriteCourses
            : store.courses

        if !searchText.isEmpty {
            result = result.filter {
                $0.title.localizedCaseInsensitiveContains(searchText)
            }
        }

        return result
    }

    var body: some View {
        NavigationStack {
            List {
                if displayedCourses.isEmpty {
                    ContentUnavailableView(
                        "No Courses Found",
                        systemImage: "book",
                        description: Text("Try changing your search or favourite filter.")
                    )
                } else {
                    ForEach(displayedCourses) { course in
                        NavigationLink {
                            CourseDetailView(courseID: course.id)
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 5) {
                                    Text(course.title)
                                        .font(.headline)

                                    Text(course.category)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)

                                    Text(course.duration)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }

                                Spacer()

                                FavouriteButton(
                                    isFavourite: Binding(
                                        get: {
                                            store.isFavourite(course.id)
                                        },
                                        set: {
                                            store.setFavourite(
                                                $0,
                                                for: course.id
                                            )
                                        }
                                    )
                                )
                            }
                            .padding(.vertical, 5)
                        }
                    }
                }
            }
            .navigationTitle("Course Explorer")
            .searchable(text: $searchText)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showFavouritesOnly.toggle()
                    } label: {
                        Image(systemName: showFavouritesOnly
                              ? "heart.fill" : "heart")
                    }
                    .accessibilityLabel(
                        showFavouritesOnly
                        ? "Show all courses"
                        : "Show favourite courses"
                    )
                }
            }
        }
    }
}
