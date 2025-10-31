import SwiftUI

struct Reaction: Identifiable, Codable {
    let id = UUID()
    let fratId: UUID
    let userId: String // In a real app, this would be a proper user ID
    let userName: String
    let emoji: String
    let timestamp: Date

    // MARK: - Computed Properties

    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: timestamp)
    }

    var relativeTime: String {
        let now = Date()
        let calendar = Calendar.current
        let components = calendar.dateComponents([.hour, .day, .weekOfYear, .month, .year], from: timestamp, to: now)

        if let years = components.year, years > 0 {
            return "\(years) year\(years > 1 ? "s" : "") ago"
        } else if let months = components.month, months > 0 {
            return "\(months) month\(months > 1 ? "s" : "") ago"
        } else if let weeks = components.weekOfYear, weeks > 0 {
            return "\(weeks) week\(weeks > 1 ? "s" : "") ago"
        } else if let days = components.day, days > 0 {
            return "\(days) day\(days > 1 ? "s" : "") ago"
        } else if let hours = components.hour, hours > 0 {
            return "\(hours) hour\(hours > 1 ? "s" : "") ago"
        } else {
            return "Just now"
        }
    }

    // MARK: - Mock Data

    static func mockReactions(for fratId: UUID) -> [Reaction] {
        let userNames = ["Alex J.", "Sarah M.", "Mike R.", "Jessica L.", "David K.", "Emily T.", "Chris P.", "Amanda W.", "Ryan S.", "Lisa H.", "Kevin B.", "Natalie C.", "Tyler D.", "Hannah E.", "Jordan F."]
        let emojis = ["🔥", "💯", "😎", "🤝", "⭐", "🎉", "👏", "💪", "🏆", "🌟", "👍", "❤️", "🚀", "💎", "⚡"]

        var reactions: [Reaction] = []

        // Generate 10-30 reactions per frat
        let reactionCount = Int.random(in: 10...30)

        for i in 0..<reactionCount {
            let userName = userNames[i % userNames.count]
            let emoji = emojis[i % emojis.count]

            let timestamp = Date().addingTimeInterval(-Double.random(in: 1...180) * 24 * 3600) // Random time in last 6 months

            reactions.append(Reaction(
                fratId: fratId,
                userId: "user_\(i)",
                userName: userName,
                emoji: emoji,
                timestamp: timestamp
            ))
        }

        // Sort by timestamp (most recent first)
        return reactions.sorted { $0.timestamp > $1.timestamp }
    }

    // MARK: - Static Helper Methods

    static func getTopEmojis(from reactions: [Reaction]) -> [(emoji: String, count: Int)] {
        let emojiCounts = Dictionary(grouping: reactions, by: { $0.emoji })
            .mapValues { $0.count }
            .sorted { $0.value > $1.value }
            .prefix(5)

        return emojiCounts.map { (emoji: $0.key, count: $0.value) }
    }

    static func getRecentReactions(from reactions: [Reaction], limit: Int = 5) -> [Reaction] {
        return Array(reactions.prefix(limit))
    }
}
