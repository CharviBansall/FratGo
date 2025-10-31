import SwiftUI

struct Member: Identifiable, Codable {
    let id = UUID()
    let fratId: UUID
    let name: String
    let role: MemberRole
    let joinDate: Date
    let graduationYear: Int?
    let major: String?
    let hometown: String?
    let profileImage: String?
    let bio: String?
    let isActive: Bool

    // MARK: - Computed Properties

    var displayName: String {
        return name
    }

    var roleDisplayText: String {
        switch role {
        case .pledge:
            return "Pledge"
        case .active:
            return "Active Member"
        case .officer:
            return "Officer"
        case .president:
            return "President"
        case .alumni:
            return "Alumni"
        }
    }

    var timeInFrat: String {
        let now = Date()
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year, .month], from: joinDate, to: now)

        if let years = components.year, years > 0 {
            return "\(years) year\(years > 1 ? "s" : "")"
        } else if let months = components.month, months > 0 {
            return "\(months) month\(months > 1 ? "s" : "")"
        } else {
            return "New member"
        }
    }

    // MARK: - Mock Data

    static func mockMembers(for fratId: UUID) -> [Member] {
        let firstNames = ["Alex", "Jordan", "Taylor", "Morgan", "Casey", "Riley", "Avery", "Quinn", "Parker", "Cameron"]
        let lastNames = ["Johnson", "Williams", "Brown", "Jones", "Garcia", "Miller", "Davis", "Rodriguez", "Martinez", "Hernandez"]
        let majors = ["Computer Science", "Business", "Engineering", "Biology", "Psychology", "Political Science", "English", "History", "Mathematics", "Art"]
        let hometowns = ["New York, NY", "Los Angeles, CA", "Chicago, IL", "Houston, TX", "Phoenix, AZ", "Philadelphia, PA", "San Antonio, TX", "San Diego, CA", "Dallas, TX", "San Jose, CA"]

        var members: [Member] = []

        // Generate members based on frat size
        let memberCount = Int.random(in: 8...25)

        for i in 0..<memberCount {
            let firstName = firstNames.randomElement()!
            let lastName = lastNames.randomElement()!
            let name = "\(firstName) \(lastName)"

            // Determine role based on position in list (first few are officers, last few are pledges)
            let role: MemberRole
            if i < 3 {
                role = [.president, .officer].randomElement()!
            } else if i < memberCount - 3 {
                role = .active
            } else {
                role = .pledge
            }

            let joinDate = Date().addingTimeInterval(-Double.random(in: 30...1000) * 24 * 3600) // Random time in last 1-3 years
            let graduationYear = Calendar.current.component(.year, from: joinDate) + Int.random(in: 2...5)

            members.append(Member(
                fratId: fratId,
                name: name,
                role: role,
                joinDate: joinDate,
                graduationYear: graduationYear,
                major: majors.randomElement(),
                hometown: hometowns.randomElement(),
                profileImage: "member_\(i)",
                bio: "Passionate about brotherhood and making lasting memories with my frat brothers.",
                isActive: true
            ))
        }

        return members
    }
}

enum MemberRole: String, Codable, CaseIterable {
    case pledge = "pledge"
    case active = "active"
    case officer = "officer"
    case president = "president"
    case alumni = "alumni"

    var color: Color {
        switch self {
        case .pledge:
            return .orange
        case .active:
            return .blue
        case .officer:
            return .purple
        case .president:
            return .red
        case .alumni:
            return .gray
        }
    }

    var displayIcon: String {
        switch self {
        case .pledge:
            return "star.circle"
        case .active:
            return "person.circle"
        case .officer:
            return "shield.checkerboard"
        case .president:
            return "crown"
        case .alumni:
            return "graduationcap"
        }
    }
}
