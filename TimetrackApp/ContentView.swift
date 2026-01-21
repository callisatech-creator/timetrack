import SwiftUI

struct ContentView: View {
    @State private var tasks: [Task] = []
    @State private var newTitle = ""
    @State private var newDuration = "30"
    @State private var newType: TaskType = .work
    @State private var dayStart = Calendar.current.date(bySettingHour: 9, minute: 0, second: 0, of: Date()) ?? Date()
    @State private var dayEnd = Calendar.current.date(bySettingHour: 18, minute: 0, second: 0, of: Date()) ?? Date()
    @State private var breakMinutes = 5

    private var schedule: [MinuteSlot] {
        DayPlanner.buildSchedule(
            tasks: tasks,
            dayStart: dayStart,
            dayEnd: dayEnd,
            breakMinutesBetweenTasks: breakMinutes
        )
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Day setup") {
                    DatePicker("Start", selection: $dayStart, displayedComponents: .hourAndMinute)
                    DatePicker("End", selection: $dayEnd, displayedComponents: .hourAndMinute)
                    Stepper("Transition breaks: \(breakMinutes) min", value: $breakMinutes, in: 0...30)
                }

                Section("Add a task") {
                    TextField("Task name", text: $newTitle)
                    TextField("Duration (minutes)", text: $newDuration)
                        .keyboardType(.numberPad)
                    Picker("Type", selection: $newType) {
                        ForEach(TaskType.allCases) { type in
                            Text(type.rawValue).tag(type)
                        }
                    }
                    Button("Add task") {
                        let duration = Int(newDuration) ?? 30
                        let title = newTitle.trimmingCharacters(in: .whitespacesAndNewlines)
                        tasks.append(Task(title: title, durationMinutes: duration, type: newType))
                        newTitle = ""
                        newDuration = "30"
                        newType = .work
                    }
                }

                Section("Tasks") {
                    if tasks.isEmpty {
                        Text("Add meetings, work, and breaks to build your day.")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(tasks) { task in
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(task.title.isEmpty ? task.type.rawValue : task.title)
                                        .font(.headline)
                                    Text("\(task.durationMinutes) min • \(task.type.rawValue)")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                Image(systemName: task.type.blocksApps ? "lock.fill" : "lock.open")
                                    .foregroundStyle(task.type.blocksApps ? .red : .green)
                            }
                        }
                        .onDelete { indexSet in
                            tasks.remove(atOffsets: indexSet)
                        }
                    }
                }

                Section("Minute-by-minute plan") {
                    if schedule.isEmpty {
                        Text("Your schedule will appear here once tasks are added.")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(schedule) { slot in
                            let formatter = DateFormatter()
                            formatter.dateFormat = "h:mm a"
                            let blockState = AppBlockingService.state(for: slot)
                            HStack(alignment: .top) {
                                Text(formatter.string(from: slot.time))
                                    .font(.caption)
                                    .frame(width: 70, alignment: .leading)
                                VStack(alignment: .leading) {
                                    Text(slot.activity)
                                    Text(blockState.summary)
                                        .font(.caption2)
                                        .foregroundStyle(blockState.isBlocking ? .red : .green)
                                }
                                Spacer()
                            }
                        }
                    }
                }

                Section("App blocking") {
                    Text("When a slot is marked as Work or Meeting, the app will enable blocking using iOS Screen Time APIs (FamilyControls + ManagedSettings). Breaks and personal time automatically lift the block.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Day Planner")
        }
    }
}

#Preview {
    ContentView()
}
