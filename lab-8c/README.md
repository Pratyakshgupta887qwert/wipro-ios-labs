# Lab 8C - State Management

## Objective
Understand SwiftUI state ownership and data sharing using
@State, @Observable, @Environment and @Binding.

## Features
- Course Explorer with multiple courses.
- Search courses using local state.
- Add and remove favourite courses.
- Filter the list to show favourite courses.
- Favourite changes remain synchronized between
  CourseListView and CourseDetailView.

## State Management

### 1. @State
Used in CourseExplorerApp to own the CourseStore.
Also used in CourseListView for search text and
the favourite filter.

### 2. @Observable
Used in CourseStore to make shared course data
observable. Changes automatically update dependent views.

### 3. @Environment
Used in CourseListView and CourseDetailView to access
the shared CourseStore.

### 4. @Binding
Used in FavouriteButton to modify the favourite value
owned by the parent view.

## State Ownership Explanation

Local state should remain inside a view when it is only
needed by that view, such as search text.

Shared state should be stored in a common observable
model when multiple views need to read or modify it.

Bindings allow child views to modify state owned by
their parent without creating separate copies.

## Testing
- Tested favourite and unfavourite actions.
- Verified synchronization between list and detail.
- Tested search and favourite filtering.
- Tested the empty favourites state.

## Deployment Target
iOS 17 or later.
