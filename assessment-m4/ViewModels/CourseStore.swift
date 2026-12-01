import Foundation
import Observation

@Observable
final class CourseStore {

    var courses: [Course] = Course.sampleCourses

    func toggleFavourite(for courseID: Int) {
        guard let index = courses.firstIndex(where: {
            $0.id == courseID
        }) else {
            return
        }

        courses[index].isFavourite.toggle()
    }

    func setFavourite(_ value: Bool, for courseID: Int) {
        guard let index = courses.firstIndex(where: {
            $0.id == courseID
        }) else {
            return
        }

        courses[index].isFavourite = value
    }

    func isFavourite(_ courseID: Int) -> Bool {
        courses.first(where: {
            $0.id == courseID
        })?.isFavourite ?? false
    }

    var favouriteCourses: [Course] {
        courses.filter { $0.isFavourite }
    }
}
