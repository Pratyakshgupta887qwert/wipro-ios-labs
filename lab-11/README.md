# Lab 11 – Instruments: Measure, Diagnose, Improve

## Objective
Profile a SwiftUI application using Instruments, identify a performance issue, and implement a targeted optimization.

## Tools Used
- Swift
- SwiftUI
- Xcode
- Instruments
- Time Profiler
- Allocations

## Application
Course Explorer displays a list of 1,000 course records.

## Issue Investigated
The original implementation repeatedly created DateFormatter instances while rendering course rows.

## Optimization
A static DateFormatter instance was introduced and reused instead of creating new instances repeatedly.

## Profiling Process
1. Ran the app on an iOS Simulator.
2. Used Time Profiler to inspect CPU activity.
3. Used Allocations to inspect memory allocations.
4. Recorded baseline observations.
5. Implemented the optimization.
6. Repeated the same workload.
7. Compared before-and-after observations.

## Result
The implementation was changed to reuse a DateFormatter. Actual performance and allocation differences are documented in `Reports/PerformanceReport.md`.

## Evidence
Screenshots and Instruments traces should be added after profiling on macOS.

## Conclusion
Instruments helps developers diagnose unnecessary work and evaluate optimizations using actual measurements.
