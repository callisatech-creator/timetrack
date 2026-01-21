import Foundation

enum TaskType: String, CaseIterable, Identifiable {
    case meeting = "Meeting"
    case work = "Work"
    case breakTime = "Break"
    case personal = "Personal"

    var id: String { rawValue }

    var blocksApps: Bool {
        switch self {
        case .meeting, .work:
            return true
        case .breakTime, .personal:
            return false
        }
    }
}

struct Task: Identifiable {
    let id = UUID()
    var title: String
    var durationMinutes: Int
    var type: TaskType
}

struct MinuteSlot: Identifiable {
    let id = UUID()
    var time: Date
    var activity: String
    var blocksApps: Bool
}
