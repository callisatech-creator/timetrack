import Foundation

struct AppBlockingState {
    var isBlocking: Bool
    var summary: String
}

struct AppBlockingService {
    static func state(for slot: MinuteSlot) -> AppBlockingState {
        if slot.blocksApps {
            return AppBlockingState(isBlocking: true, summary: "Blocking distracting apps")
        }
        return AppBlockingState(isBlocking: false, summary: "Apps unblocked")
    }
}
