
# Lab 5B - Async/Await and Task

## Objective
To understand Swift concurrency using async, await and Task.

## Features
- Fetch a list of courses asynchronously
- Loading indicator
- Success state
- Empty state
- Failure state
- Cancel running task
- Retry failed request
- Prevent duplicate submissions

## Concepts Used

### Async and Await
Used to perform asynchronous operations and wait for their results.

### Task
Used to start asynchronous work.

### Cancellation
Used to stop a request when it is no longer needed.

### Main Actor
Used to update UI-related state safely.

## Testing
The course service simulates a three-second API response.

The following cases were tested:
1. Successful response
2. Empty response
3. Failed response
4. Cancelled request

## Difference Between Async and Task

An async function declares asynchronous work.
A Task creates and starts an asynchronous unit of work.

## Conclusion
This lab helped me understand how to write asynchronous
code using Swift concurrency and handle loading, success,
empty, failure and cancellation states.
