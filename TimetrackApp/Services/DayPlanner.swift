import Foundation

struct DayPlanner {
    static func buildSchedule(
        tasks: [Task],
        dayStart: Date,
        dayEnd: Date,
        breakMinutesBetweenTasks: Int
    ) -> [MinuteSlot] {
        guard dayStart < dayEnd else { return [] }
        var schedule: [MinuteSlot] = []
        var current = dayStart

        for (index, task) in tasks.enumerated() {
            let taskMinutes = max(task.durationMinutes, 1)
            schedule.append(contentsOf: minuteSlots(
                from: current,
                minutes: taskMinutes,
                activity: task.title.isEmpty ? task.type.rawValue : task.title,
                blocksApps: task.type.blocksApps
            ))
            current = Calendar.current.date(byAdding: .minute, value: taskMinutes, to: current) ?? current

            if index < tasks.count - 1, breakMinutesBetweenTasks > 0 {
                schedule.append(contentsOf: minuteSlots(
                    from: current,
                    minutes: breakMinutesBetweenTasks,
                    activity: "Transition Break",
                    blocksApps: false
                ))
                current = Calendar.current.date(byAdding: .minute, value: breakMinutesBetweenTasks, to: current) ?? current
            }

            if current >= dayEnd {
                break
            }
        }

        if current < dayEnd {
            let remainingMinutes = Calendar.current.dateComponents([.minute], from: current, to: dayEnd).minute ?? 0
            if remainingMinutes > 0 {
                schedule.append(contentsOf: minuteSlots(
                    from: current,
                    minutes: remainingMinutes,
                    activity: "Open Time",
                    blocksApps: false
                ))
            }
        }

        return schedule.filter { $0.time < dayEnd }
    }

    private static func minuteSlots(from start: Date, minutes: Int, activity: String, blocksApps: Bool) -> [MinuteSlot] {
        guard minutes > 0 else { return [] }
        return (0..<minutes).compactMap { offset in
            guard let time = Calendar.current.date(byAdding: .minute, value: offset, to: start) else { return nil }
            return MinuteSlot(time: time, activity: activity, blocksApps: blocksApps)
        }
    }
}
