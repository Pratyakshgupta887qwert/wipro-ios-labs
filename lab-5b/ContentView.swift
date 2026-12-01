
import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = CourseViewModel()
    @State private var selectedMode = 0

    private var fetchMode: FetchMode {
        switch selectedMode {
        case 1:
            return .empty
        case 2:
            return .failure
        default:
            return .success
        }
    }

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {

                Text("Course Finder")
                    .font(.largeTitle)
                    .bold()

                Picker("Test Response", selection: $selectedMode) {
                    Text("Success").tag(0)
                    Text("Empty").tag(1)
                    Text("Failure").tag(2)
                }
                .pickerStyle(SegmentedPickerStyle())

                Group {
                    switch viewModel.state {

                    case .idle:
                        Text("Press the button to load courses.")

                    case .loading:
                        ProgressView("Loading courses...")
                        Button("Cancel") {
                            viewModel.cancelFetching()
                        }
                        .foregroundColor(.red)

                    case .success(let courses):
                        List(courses) { course in
                            VStack(alignment: .leading) {
                                Text(course.name)
                                    .font(.headline)

                                Text(course.duration)
                                    .foregroundColor(.gray)
                            }
                        }

                    case .empty:
                        Text("No courses available.")
                            .foregroundColor(.orange)

                    case .failure(let message):
                        Text(message)
                            .foregroundColor(.red)

                        Button("Retry") {
                            viewModel.retry(mode: fetchMode)
                        }
                    }
                }

                if case .loading = viewModel.state {
                    EmptyView()
                } else {
                    Button("Fetch Courses") {
                        viewModel.fetchCourses(mode: fetchMode)
                    }
                    .buttonStyle(.borderedProminent)
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Async/Await Demo")
        }
    }
}
