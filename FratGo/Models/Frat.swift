import SwiftUI

struct Frat: Identifiable, Codable {
    let id = UUID()
    let name: String
    let fullName: String
    let description: String
    let foundedYear: Int
    let chapter: String
    let colors: [String]
    let mascot: String
    let houseAddress: String
    let memberCount: Int
    let averageRating: Double
    let totalRatings: Int
    let isActive: Bool
    let profileImage: String?
    let bannerImage: String?
    let website: String?
    let socialMedia: [String: String]

    // MARK: - Computed Properties

    var displayName: String {
        return fullName.isEmpty ? name : fullName
    }

    var ratingStars: String {
        let fullStars = Int(averageRating)
        let hasHalfStar = averageRating - Double(fullStars) >= 0.5
        var stars = String(repeating: "★", count: fullStars)
        if hasHalfStar {
            stars += "☆"
        }
        return stars
    }

    var ratingDescription: String {
        if totalRatings == 0 {
            return "No ratings yet"
        }
        return String(format: "%.1f", averageRating) + " • \(totalRatings) rating\(totalRatings == 1 ? "" : "s")"
    }

    // MARK: - Mock Data

    static let mockFrats: [Frat] = [
        Frat(
            name: "ΑΒΓ",
            fullName: "Alpha Beta Gamma",
            description: "The most prestigious fraternity on campus, known for academic excellence and strong brotherhood bonds.",
            foundedYear: 1923,
            chapter: "Delta Chapter",
            colors: ["#7D3AC1", "#4A90E2"],
            mascot: "The Griffin",
            houseAddress: "123 Greek Row",
            memberCount: 85,
            averageRating: 4.2,
            totalRatings: 127,
            isActive: true,
            profileImage: "frat_alpha",
            bannerImage: "banner_alpha",
            website: "https://abg.edu",
            socialMedia: [
                "instagram": "@abg_delta",
                "twitter": "@ABGDelta"
            ]
        ),
        Frat(
            name: "ΔΕΖ",
            fullName: "Delta Epsilon Zeta",
            description: "Focused on community service and leadership development. Known for organizing the biggest philanthropy events.",
            foundedYear: 1956,
            chapter: "Gamma Chapter",
            colors: ["#2E8B57", "#FFD700"],
            mascot: "The Phoenix",
            houseAddress: "456 Greek Row",
            memberCount: 72,
            averageRating: 4.5,
            totalRatings: 98,
            isActive: true,
            profileImage: "frat_delta",
            bannerImage: "banner_delta",
            website: "https://dez.edu",
            socialMedia: [
                "instagram": "@dez_gamma",
                "facebook": "DeltaEpsilonZeta"
            ]
        ),
        Frat(
            name: "ΚΛΜ",
            fullName: "Kappa Lambda Mu",
            description: "The party fraternity with the best social events and mixers. Always the center of campus nightlife.",
            foundedYear: 1978,
            chapter: "Beta Chapter",
            colors: ["#FF6B6B", "#4ECDC4"],
            mascot: "The Tiger",
            houseAddress: "789 Greek Row",
            memberCount: 94,
            averageRating: 3.8,
            totalRatings: 156,
            isActive: true,
            profileImage: "frat_kappa",
            bannerImage: "banner_kappa",
            website: "https://klm.edu",
            socialMedia: [
                "instagram": "@klm_beta",
                "tiktok": "@KLMParties"
            ]
        ),
        Frat(
            name: "ΣΦΩ",
            fullName: "Sigma Phi Omega",
            description: "Athletic powerhouse with championship-winning teams in multiple sports. Strong focus on physical fitness.",
            foundedYear: 1942,
            chapter: "Alpha Chapter",
            colors: ["#8B4513", "#DEB887"],
            mascot: "The Lion",
            houseAddress: "321 Greek Row",
            memberCount: 67,
            averageRating: 4.1,
            totalRatings: 89,
            isActive: true,
            profileImage: "frat_sigma",
            bannerImage: "banner_sigma",
            website: "https://sfo.edu",
            socialMedia: [
                "instagram": "@sfo_alpha",
                "youtube": "SigmaPhiOmega"
            ]
        ),
        Frat(
            name: "ΘΧΨ",
            fullName: "Theta Chi Psi",
            description: "Creative arts fraternity known for theater productions, music events, and artistic expression.",
            foundedYear: 1964,
            chapter: "Epsilon Chapter",
            colors: ["#9370DB", "#FFB6C1"],
            mascot: "The Muse",
            houseAddress: "654 Greek Row",
            memberCount: 58,
            averageRating: 4.3,
            totalRatings: 76,
            isActive: true,
            profileImage: "frat_theta",
            bannerImage: "banner_theta",
            website: "https://tcp.edu",
            socialMedia: [
                "instagram": "@tcp_epsilon",
                "spotify": "ThetaChiPsi"
            ]
        ),
        Frat(
            name: "ΒΓΔ",
            fullName: "Beta Gamma Delta",
            description: "Tech-focused fraternity with hackathons, startup incubators, and innovation challenges.",
            foundedYear: 1987,
            chapter: "Zeta Chapter",
            colors: ["#1E90FF", "#32CD32"],
            mascot: "The Circuit",
            houseAddress: "987 Greek Row",
            memberCount: 61,
            averageRating: 4.0,
            totalRatings: 82,
            isActive: true,
            profileImage: "frat_beta",
            bannerImage: "banner_beta",
            website: "https://bgd.edu",
            socialMedia: [
                "instagram": "@bgd_zeta",
                "linkedin": "BetaGammaDelta"
            ]
        )
    ]
}
