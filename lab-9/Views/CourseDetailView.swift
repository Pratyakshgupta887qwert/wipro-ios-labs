import SwiftUI

struct CourseDetailView: View {

    @Environment(CourseStore.self) private var store

    let courseID: Int

    private var course: Course? {
        store.courses.first {
            $0.id == courseID
        }
    }

    var body: some View {
        Group {
            if let course {
                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {

                        Image(systemName: "book.closed.fill")
                            .font(.system(size: 65))
                            .foregroundStyle(.blue)
                            .frame(maxWidth: .infinity)
                            .padding()

                        Text(course.title)
                            .font(.largeTitle.bold())

                        Text(course.category)
                            .font(.headline)
                            .foregroundStyle(.secondary)

                        Divider()

                        Text("Course Description")
                            .font(.title2.bold())

                        Text(course.description)

                        Label(
                            course.instructor,
                            systemImage: "person"
                        )

                        Label(
                            course.duration,
                            systemImage: "clock"
                        )

                        HStack {
                            Text("Favourite")
                                .font(.headline)

                            Spacer()

                            FavouriteButton(
                                isFavourite: Binding(
                                    get: {
                                        store.isFavourite(courseID)
                                    },
                                    set: {
                                        store.setFavourite(
                                            $0,
                                            for: courseID
                                        )
                                    }
                                )
                            )
                        }
                        .padding(.top)
                    }
                    .padding()
                }
                .navigationTitle("Course Details")
                .navigationBarTitleDisplayMode(.inline)

            } else {
                ContentUnavailableView(
                    "Course Not Found",
                    systemImage: "book"
                )
            }
        }
    }
}
