
# Lab 5A - GCD, Queues and Main-Thread UI

## Objective
To understand Grand Central Dispatch (GCD) and perform
background operations without blocking the main thread.

## Application
A simple UIKit Data Loader application.

## Features
- Background data loading
- Loading indicator
- Disabled button during loading
- Delayed response using asyncAfter
- Main-thread UI updates
- Thread execution logging

## GCD Concepts

1. DispatchQueue.global()
   Used to perform background work.

2. DispatchQueue.main
   Used for UI updates.

3. async
   Schedules work asynchronously.

4. asyncAfter
   Executes scheduled work after a delay.

## Execution Flow

1. User presses Load Data.
2. Loading indicator starts.
3. Button is disabled.
4. Background operation starts.
5. Operation takes 3 seconds.
6. Main queue receives the result after a delay.
7. Label is updated.
8. Loading indicator stops.
9. Button is enabled again.

<img width="280" height="667" alt="image" src="https://github.com/user-attachments/assets/c6f04907-8543-4301-a270-4e077f344634" />

## Event Log

The console shows whether the operation is running
on the main thread or a background thread.

## Why UI Updates Use the Main Thread

UIKit UI operations should be performed on the main thread.
Background work on the main queue can freeze the interface
and make the application unresponsive.

## Conclusion

This lab helped me understand GCD, background queues,
main-thread UI updates and delayed execution.
It also demonstrated how to prevent duplicate submissions
while an operation is running.
