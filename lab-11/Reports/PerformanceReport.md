# Lab 11 – Instruments: Measure, Diagnose, Improve

## 1. Objective

The objective of this lab was to use Apple's Instruments profiling tools to identify unnecessary work in a SwiftUI application, apply a targeted optimization, and compare performance observations before and after the change.

## 2. Application and Test Environment

- Application: Course Explorer
- Framework: SwiftUI
- Language: Swift
- Profiling tool: Xcode Instruments
- Instruments templates: Time Profiler and Allocations
- Test workload: Scrolling through a list of 1,000 courses
- Device: [Simulator/device model]
- iOS version: [Version]
- Xcode version: [Version]

## 3. Issue Identified

The original CourseRowView created a new DateFormatter whenever the formatted date property was evaluated.

Since SwiftUI can evaluate view properties repeatedly during rendering, this resulted in unnecessary formatter initialization and potentially additional memory allocations.

## 4. Baseline Observation

Before optimization, the app was profiled using Time Profiler and Allocations while scrolling through the 1,000-course list.

Observations:
- The app displayed 1,000 course records.
- Date formatting was performed by creating formatter instances repeatedly.
- [Record actual CPU time and allocation observations.]
- [Record any scrolling delays or stuttering observed.]

## 5. Optimization Implemented

The DateFormatter instance was moved to a static stored property and reused.

Changes:
- Removed repeated DateFormatter initialization.
- Reused a shared formatter.
- Kept the same UI and course data.
- Did not change the number of list records.

## 6. After Optimization

The application was profiled again using the same simulator and scrolling workload.

Observations:
- [Record actual CPU time.]
- [Record actual allocation observations.]
- [Describe any visible change in scrolling behavior.]
- [Mention whether the profiler showed a measurable difference.]

## 7. Before and After Comparison

| Measurement | Before | After |
|---|---|---|
| Course records | 1,000 | 1,000 |
| Formatter initialization | Repeated | Reused |
| CPU time | [Actual result] | [Actual result] |
| Allocations | [Actual result] | [Actual result] |
| UI behavior | [Observation] | [Observation] |

## 8. Conclusion

This lab demonstrated how Instruments can be used to inspect application performance and memory allocations.

The investigation identified repeated DateFormatter initialization as unnecessary work. A shared formatter was introduced to reduce repeated initialization.

The before-and-after measurements should be used to determine whether this change produced a measurable performance improvement. No performance gain is claimed without supporting profiling evidence.

## 9. Evidence

Attach:
1. Before optimization – Time Profiler screenshot.
2. Before optimization – Allocations screenshot.
3. After optimization – Time Profiler screenshot.
4. After optimization – Allocations screenshot.
5. Optional exported Instruments trace files.
