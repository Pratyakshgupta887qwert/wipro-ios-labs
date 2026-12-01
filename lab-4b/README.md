
# Lab 4B - App, Scene and View Lifecycles

## Objective
To understand app, scene and view lifecycle events in SwiftUI.

## Features
- App initialization logging
- Scene active, inactive and background logging
- Home and Details screens
- View appearance and disappearance logging
- Lightweight refresh action
- Optional draft persistence

## Lifecycle Events

App.init():
Initializes the app structure.

ScenePhase:
Tracks whether the scene is active, inactive or in the background.

onAppear:
Runs when a view appears.

onDisappear:
Runs when a view disappears.

## Navigation Test

1. Launch the application.
2. Observe the Home screen appearance log.
3. Navigate to Details.
4. Observe Home disappearing and Details appearing.
5. Return to Home.
6. Observe the appearance logs again.

## Refresh Action

A lightweight refresh action is performed when the root content appears.

For foreground refreshes, scenePhase becoming active is another
appropriate lifecycle point.

## Repeated Appearance Behaviour

A view may appear and disappear multiple times during navigation.
Therefore, onAppear should not be treated as a one-time callback.

## Conclusion

This lab helped me understand the difference between app,
scene and view lifecycles. It also showed why lifecycle
callbacks should contain only relevant lightweight work.
