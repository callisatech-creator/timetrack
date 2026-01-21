# Timetrack

Timetrack is an iPhone-focused day planner that turns your to-do list into a minute-by-minute schedule and automatically blocks distracting apps during focus time.

## What the app does

- Builds a day plan hour-by-hour and minute-by-minute from meetings, work blocks, and breaks.
- Shows exactly what you should be doing at any minute.
- Locks distracting apps during work or meeting blocks and unblocks them during breaks or after hours.

## How it works

1. Enter your day start and end times.
2. Add tasks with a type (Meeting, Work, Break, Personal) and duration.
3. Timetrack generates a minute-by-minute schedule.
4. Work and meeting minutes mark the app as “blocking.” Breaks and personal time unblocks.

## iOS blocking support

The app is prepared to integrate with Apple’s Screen Time APIs:

- **FamilyControls** for app selection.
- **ManagedSettings** for shielding apps during focus time.

You’ll need to add the required entitlements and handle authorization before shipping. The `AppBlockingService` currently contains the logic stubs used by the schedule view.

## Project structure

- `TimetrackApp/ContentView.swift` – SwiftUI UI for building tasks and viewing minute-by-minute schedule.
- `TimetrackApp/Services/DayPlanner.swift` – Schedule builder.
- `TimetrackApp/Services/AppBlockingService.swift` – Blocking state logic.
- `TimetrackApp/Models/Task.swift` – Task + schedule models.

## Next steps

- Persist tasks and schedules with SwiftData or Core Data.
- Add calendar imports.
- Connect the blocking service to Screen Time entitlements.
- Add notifications for transitions.
