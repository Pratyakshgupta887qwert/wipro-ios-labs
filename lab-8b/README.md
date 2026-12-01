# Lab 8B — Navigation and Basic Template

## Project: Course Explorer

### Objective
To understand the SwiftUI application entry point and implement predictable navigation between multiple screens.

### Technologies
- Swift
- SwiftUI
- NavigationStack
- NavigationLink
- NavigationPath
- @State
- Toolbar
- Hashable and Identifiable

### Features

1. **Application Entry Point**
   - Uses the @main App structure.
   - Creates the initial screen through WindowGroup.

2. **Course List**
   - Displays available courses.
   - Uses NavigationStack and NavigationLink.

3. **Course Details**
   - Receives the selected Course model.
   - Displays course information.

4. **Toolbar**
   - Search navigation action.
   - Home action to clear the navigation path.

5. **Search**
   - Filters courses by title and category.
   - Supports navigation from search results to details.

### Navigation Flow

CourseExplorerApp → CourseListView → CourseDetailView

CourseListView → CourseSearchView → CourseDetailView

### Conclusion
Successfully implemented SwiftUI application structure, navigation, model passing, toolbar actions, search, and back navigation.
