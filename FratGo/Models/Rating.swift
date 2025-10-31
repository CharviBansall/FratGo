import SwiftUI

struct Rating: Identifiable, Codable {
    let id = UUID()
    let fratId: UUID
    let userId: String // In a real app, this would be a proper user ID
    let userName: String
    let stars: Int // 1-5 stars
    let review: String
    let timestamp: Date
    let categories: [RatingCategory]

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

    var starsDisplay: String {
        return String(repeating: "★", count: stars) + String(repeating: "☆", count: 5 - stars)
    }

    var categoryTags: String {
        return categories.map { $0.displayName }.joined(separator: " • ")
    }

    // MARK: - Mock Data

    static func mockRatings(for fratId: UUID) -> [Rating] {
        let userNames = ["Sarah M.", "Mike R.", "Jessica L.", "David K.", "Emily T.", "Chris P.", "Amanda W.", "Ryan S.", "Lisa H.", "Kevin B."]
        let reviewTemplates = [
            "Amazing brotherhood and incredible social events! The parties are always top-notch.",
            "Great group of guys who really care about academics and community service.",
            "The house is always clean and the events are well-organized. Highly recommend!",
            "Best decision I ever made. The lifelong friendships are priceless.",
            "Incredible philanthropy work and leadership opportunities.",
            "The mixers and formals are legendary. So much fun!",
            "Strong focus on personal development and networking.",
            "The alumni network is incredible for career opportunities.",
            "Best parties on campus, hands down!",
            "Really supportive environment for personal growth."
        ]

        var ratings: [Rating] = []

        // Generate 5-15 ratings per frat
        let ratingCount = Int.random(in: 5...15)

        for i in 0..<ratingCount {
            let userName = userNames[i % userNames.count]
            let stars = Int.random(in: 3...5)
            let review = reviewTemplates[i % reviewTemplates.count]

            // Generate random categories based on stars
            var categories: [RatingCategory] = []
            if stars >= 4 {
                categories = [.social, .brotherhood, .academics].shuffled().prefix(2).map { $0 }
            } else if stars == 3 {
                categories = [.social, .organization].shuffled().prefix(1).map { $0 }
            }

            let timestamp = Date().addingTimeInterval(-Double.random(in: 7...365) * 24 * 3600) // Random time in last year

            ratings.append(Rating(
                fratId: fratId,
                userId: "user_\(i)",
                userName: userName,
                stars: stars,
                review: review,
                timestamp: timestamp,
                categories: categories
            ))
        }

        // Sort by timestamp (most recent first)
        return ratings.sorted { $0.timestamp > $1.timestamp }
    }
}

enum RatingCategory: String, Codable, CaseIterable, Identifiable {
    case social = "social"
    case academics = "academics"
    case brotherhood = "brotherhood"
    case philanthropy = "philanthropy"
    case organization = "organization"
    case networking = "networking"
    case parties = "parties"
    case leadership = "leadership"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .social: return "Social"
        case .academics: return "Academics"
        case .brotherhood: return "Brotherhood"
        case .philanthropy: return "Philanthropy"
        case .organization: return "Organization"
        case .networking: return "Networking"
        case .parties: return "Parties"
        case .leadership: return "Leadership"
        }
    }

    var iconName: String {
        switch self {
        case .social: return "person.3.fill"
        case .academics: return "book.fill"
        case .brotherhood: return "heart.fill"
        case .philanthropy: return "hands.sparkles.fill"
        case .organization: return "checkmark.circle.fill"
        case .networking: return "network"
        case .parties: return "music.note"
        case .leadership: return "crown.fill"
        }
    }

    var color: Color {
        switch self {
        case .social: return .purple
        case .academics: return .blue
        case .brotherhood: return .red
        case .philanthropy: return .green
        case .organization: return .orange
        case .networking: return .indigo
        case .parties: return .pink
        case .leadership: return .yellow
        }
    }
}
