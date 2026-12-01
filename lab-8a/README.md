# Lab 8A — SwiftUI App Structure and Views

## Project: Course Explorer

### Objective
To develop a multi-view iOS application using SwiftUI and reusable custom views.

### Technologies
- Swift
- SwiftUI
- NavigationStack
- ScrollView
- VStack, HStack and ZStack
- List
- SwiftUI Previews

### Features

1. **Course Explorer**
   - Displays a title and introduction.
   - Shows multiple course cards.
   - Displays category and availability labels.

2. **Reusable Components**
   - CourseCardView
   - CategoryLabelView
   - EmptyStateView
   - CourseDetailView

3. **Navigation**
   - NavigationStack manages navigation.
   - NavigationLink opens the selected course's detail screen.

4. **Empty State**
   - Displays a message when no courses are available.
   - Includes controls to clear and restore sample courses.

5. **SwiftUI Layout**
   - VStack and HStack for arranging content.
   - ZStack for layered views.
   - ScrollView for scrolling.
   - List for structured course details.

### Component Tree

CourseExplorerApp
→ ContentView
→ CourseExplorerView
→ CourseCardView
→ CategoryLabelView
→ CourseDetailView

CourseExplorerApp
│
└── ContentView
    │
    └── CourseExplorerView
        │
        ├── NavigationStack
        │
        ├── ZStack
        │   │
        │   ├── Background
        │   │
        │   ├── ScrollView
        │   │   │
        │   │   └── VStack
        │   │       ├── HeaderView
        │   │       ├── Section Title
        │   │       └── ForEach
        │   │           └── CourseCardView
        │   │               └── CategoryLabelView
        │   │
        │   └── EmptyStateView
        │
        └── NavigationLink
            └── CourseDetailView
                └── List

### Conclusion
Successfully developed a multi-view Course Explorer application using SwiftUI, reusable components, navigation, and an empty-state interface.
