import SwiftUI

struct FriendLocation: Identifiable {
    let id = UUID()
    let memberId: UUID
    let memberName: String
    let shareLevel: ShareLevel
    let lastSeen: Date
    let exactLocation: CGPoint  // For exact positioning in the mock map
    let fuzzedOffset: CGSize    // Random offset for fuzzed locations

    var displayLocation: CGPoint {
        switch shareLevel {
        case .exact:
            return exactLocation
        case .fuzzed:
            // Apply jittered offset (50-100m equivalent in mock canvas)
            let jitterX = CGFloat.random(in: -40...40)
            let jitterY = CGFloat.random(in: -40...40)
            return CGPoint(
                x: exactLocation.x + jitterX,
                y: exactLocation.y + jitterY
            )
        case .off:
            return CGPoint(x: -1000, y: -1000) // Hidden off-screen
        }
    }

    var timeSinceLastSeen: String {
        let now = Date()
        let interval = now.timeIntervalSince(lastSeen)

        if interval < 60 {
            return "Just now"
        } else if interval < 3600 {
            let minutes = Int(interval / 60)
            return "\(minutes)m ago"
        } else if interval < 86400 {
            let hours = Int(interval / 3600)
            return "\(hours)h ago"
        } else {
            let days = Int(interval / 86400)
            return "\(days)d ago"
        }
    }

    var isVisible: Bool {
        shareLevel != .off
    }

    // MARK: - Mock Data

    static func mockFriendLocations() -> [FriendLocation] {
        let memberNames = [
            "Alex Johnson", "Jordan Williams", "Taylor Brown", "Morgan Jones",
            "Casey Garcia", "Riley Miller", "Avery Davis", "Quinn Rodriguez"
        ]

        return memberNames.enumerated().map { index, name in
            let shareLevel: ShareLevel = [.exact, .fuzzed, .off].randomElement()!
            let lastSeen = Date().addingTimeInterval(-Double.random(in: 0...7200)) // 0-2 hours ago

            // Distribute friends around the map in a grid pattern
            let row = index / 4
            let col = index % 4
            let baseX = 100 + (col * 150)
            let baseY = 100 + (row * 120)

            return FriendLocation(
                memberId: UUID(),
                memberName: name,
                shareLevel: shareLevel,
                lastSeen: lastSeen,
                exactLocation: CGPoint(x: baseX, y: baseY),
                fuzzedOffset: CGSize(width: CGFloat.random(in: -50...50), height: CGFloat.random(in: -50...50))
            )
        }
    }
}
