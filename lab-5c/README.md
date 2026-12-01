
# Lab 5C - Task Groups and Structured Concurrency

## Objective
To understand how independent asynchronous operations
can run concurrently using Swift Task Groups.

## Features
- Fetch details for multiple course IDs
- Sequential fetching
- Concurrent fetching
- Execution time comparison
- Individual request error handling
- Partial results
- Task cancellation

## Concepts Used

### Sequential Execution
Requests are executed one after another.
Each request waits for the previous request to finish.

### Concurrent Execution
Multiple requests are started using withTaskGroup.
Their results are collected as they complete.

### Error Handling
If one course request fails, the other successful
results are still returned.

### Cancellation
Task cancellation is cooperative.
The task checks cancellation and responds accordingly.

### Task Lifetime
Child tasks belong to the task group.
The group waits for all its child tasks before returning.

## Timing Comparison

Sequential execution: Approximately 10 seconds.

Concurrent execution: Approximately 3 seconds.

Actual execution time may vary.

## Failure Handling

Course ID 103 is intentionally made to fail.

The application uses a partial-results approach, so
the other successful course results are not lost.

## Conclusion
This lab helped me understand task groups,
structured concurrency, parallel execution,
cancellation and asynchronous error handling.
