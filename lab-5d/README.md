
# Lab 5D - Concurrency Safety

## Objective
To understand shared mutable state and prevent data races
using Swift concurrency features.

## Tasks Completed

1. Created an unsafe counter using a normal class.
2. Used concurrent tasks to update the shared counter.
3. Replaced the unsafe counter with an actor.
4. Tested the safe counter with multiple concurrent tasks.
5. Learned about Sendable and compiler concurrency warnings.

## Unsafe Implementation

The unsafe counter uses a normal class with a mutable
count property.

Multiple tasks update the same property at the same time.
This can cause a data race and an incorrect result.

Swift 6 strict concurrency checking may report an error
when this unsafe class is shared between tasks.

## Safe Implementation

The safe counter uses an actor.

An actor protects its mutable properties and controls
access to its state.

Tasks use await when accessing actor-isolated methods.

## Sendable

Sendable is a protocol that helps Swift check whether
values can safely cross concurrency boundaries.

Value types with Sendable properties are generally safe
to transfer between tasks.

Mutable classes are not automatically Sendable.

## Testing

The safe counter was tested with 1000 concurrent tasks,
each performing 100 increments.

Expected result: 100000

Actual result: 100000

The repeated test also checks the counter five times.

## Compiler Warnings

The unsafe implementation may produce a Swift 6
concurrency diagnostic because a mutable class is
being shared across concurrent tasks.

The actor-based implementation compiles without
requiring unsafe Sendable annotations.

## Conclusion

This lab helped me understand data races, shared
mutable state, actors and Sendable.

Using actors makes concurrent code safer by protecting
shared mutable data.
