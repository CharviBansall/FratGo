import SwiftUI

struct FratDetailView: View {
    let frat: Frat
    @EnvironmentObject var mockStore: SimpleMockStore
    @State private var selectedTab = 0

    var members: [Member] {
        mockStore.members.filter { $0.fratId == frat.id }
    }

    var ratings: [Rating] {
        mockStore.ratings.filter { $0.fratId == frat.id }
    }

    var reactions: [Reaction] {
        mockStore.reactions.filter { $0.fratId == frat.id }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Header Section
                FratHeaderSection(frat: frat, reactions: reactions)

                // Tab Selection
                Picker("Section", selection: $selectedTab) {
                    Text("Overview").tag(0)
                    Text("Members").tag(1)
                    Text("Reviews").tag(2)
                    Text("Reactions").tag(3)
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding(.horizontal)

                // Content based on selected tab
                if selectedTab == 0 {
                    FratOverviewSection(frat: frat, members: members, ratings: ratings, reactions: reactions)
                } else if selectedTab == 1 {
                    FratMembersSection(members: members)
                } else if selectedTab == 2 {
                    FratReviewsSection(ratings: ratings)
                } else {
                    FratReactionsSection(reactions: reactions)
                }
            }
            .padding(.vertical)
        }
        .navigationTitle(frat.displayName)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct FratHeaderSection: View {
    let frat: Frat
    let reactions: [Reaction]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Banner image placeholder
            ZStack(alignment: .bottomLeading) {
                Rectangle()
                    .fill(LinearGradient(
                        colors: frat.colors.compactMap { Color(hex: $0) } + [Color(hex: frat.colors.first ?? "#7D3AC1")],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                    .frame(height: 150)
                    .cornerRadius(12)

                // Frat emblem overlay
                ZStack {
                    Circle()
                        .fill(Color.white.opacity(0.9))
                        .frame(width: 80, height: 80)

                    Text(frat.name.prefix(2))
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(Color(hex: frat.colors.first ?? "#7D3AC1"))
                }
                .offset(x: 20, y: 20)
            }

            // Basic info
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(frat.displayName)
                        .font(.title)
                        .fontWeight(.bold)

                    Spacer()

                    HStack(spacing: 4) {
                        Text(frat.ratingStars)
                            .font(.title2)
                        Text("\(frat.averageRating, specifier: "%.1f")")
                            .font(.title2)
                            .fontWeight(.semibold)
                    }
                }

                Text(frat.chapter)
                    .font(.headline)
                    .foregroundColor(.secondary)

                Text(frat.description)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .lineLimit(3)

                // Top reactions
                if !reactions.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(Reaction.getTopEmojis(from: reactions).prefix(6), id: \.emoji) { emoji, count in
                                HStack(spacing: 2) {
                                    Text(emoji)
                                        .font(.title3)
                                    Text("\(count)")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.secondary.opacity(0.1))
                                .cornerRadius(12)
                            }
                        }
                    }
                }
            }
            .padding(.horizontal)
        }
        .padding(.horizontal)
    }
}

struct FratOverviewSection: View {
    let frat: Frat
    let members: [Member]
    let ratings: [Rating]
    let reactions: [Reaction]

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Quick Stats
            HStack(spacing: 16) {
                StatCard(
                    title: "Members",
                    value: "\(frat.memberCount)",
                    icon: "person.3.fill",
                    color: .blue
                )

                StatCard(
                    title: "Founded",
                    value: "\(frat.foundedYear)",
                    icon: "calendar",
                    color: .green
                )

                StatCard(
                    title: "Reviews",
                    value: "\(ratings.count)",
                    icon: "star.fill",
                    color: .orange
                )

                StatCard(
                    title: "Reactions",
                    value: "\(reactions.count)",
                    icon: "hand.thumbsup.fill",
                    color: .purple
                )
            }

            // Social Media Links
            if !frat.socialMedia.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Social Media")
                        .font(.headline)

                    ForEach(Array(frat.socialMedia.keys.sorted()), id: \.self) { platform in
                        if let handle = frat.socialMedia[platform] {
                            HStack {
                                Image(systemName: socialIcon(for: platform))
                                    .foregroundColor(.secondary)
                                Text(handle)
                                    .font(.subheadline)
                                    .foregroundColor(Color(hex: "#7D3AC1"))
                            }
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
            }

            // Mascot & Colors
            VStack(alignment: .leading, spacing: 8) {
                Text("About")
                    .font(.headline)

                HStack {
                    Text("Mascot:")
                        .fontWeight(.medium)
                    Text(frat.mascot)
                        .foregroundColor(.secondary)
                }

                HStack {
                    Text("Colors:")
                        .fontWeight(.medium)
                    HStack(spacing: 4) {
                        ForEach(frat.colors, id: \.self) { colorHex in
                            Circle()
                                .fill(Color(hex: colorHex))
                                .frame(width: 20, height: 20)
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(12)

            // Recent Activity
            VStack(alignment: .leading, spacing: 12) {
                Text("Recent Activity")
                    .font(.headline)

                ForEach(Reaction.getRecentReactions(from: reactions, limit: 3), id: \.id) { reaction in
                    HStack {
                        Text(reaction.emoji)
                            .font(.title2)
                        Text(reaction.userName)
                            .font(.subheadline)
                        Spacer()
                        Text(reaction.relativeTime)
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 4)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(12)
        }
        .padding(.horizontal)
    }

    private func socialIcon(for platform: String) -> String {
        switch platform.lowercased() {
        case "instagram": return "camera"
        case "twitter": return "bird"
        case "facebook": return "f.circle"
        case "tiktok": return "music.note"
        case "youtube": return "play.tv"
        case "linkedin": return "link"
        case "spotify": return "music.note"
        default: return "link"
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        VStack {
            Image(systemName: icon)
                .foregroundColor(color)
                .font(.title2)

            Text(value)
                .font(.title3)
                .fontWeight(.bold)

            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct FratMembersSection: View {
    let members: [Member]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Members (\(members.count))")
                .font(.headline)
                .padding(.horizontal)

            ForEach(members) { member in
                MemberRow(member: member)
            }
        }
    }
}

struct MemberRow: View {
    let member: Member

    var body: some View {
        HStack {
            // Profile image placeholder
            ZStack {
                Circle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 50, height: 50)

                Image(systemName: member.role.displayIcon)
                    .foregroundColor(member.role.color)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(member.displayName)
                    .font(.headline)

                HStack {
                    Text(member.roleDisplayText)
                        .font(.caption)
                        .foregroundColor(member.role.color)

                    Text("•")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text(member.timeInFrat)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                if let major = member.major {
                    Text(major)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            if let hometown = member.hometown {
                Text(hometown)
                    .font(.caption2)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}

struct FratReviewsSection: View {
    let ratings: [Rating]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Reviews (\(ratings.count))")
                .font(.headline)
                .padding(.horizontal)

            if ratings.isEmpty {
                Text("No reviews yet")
                    .foregroundColor(.secondary)
                    .padding()
            } else {
                ForEach(ratings.prefix(10)) { rating in
                    RatingRow(rating: rating)
                }
            }
        }
    }
}

struct RatingRow: View {
    let rating: Rating

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(rating.userName)
                    .font(.subheadline)
                    .fontWeight(.medium)

                Spacer()

                Text(rating.starsDisplay)
                    .font(.subheadline)

                Text(rating.relativeTime)
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }

            Text(rating.review)
                .font(.body)
                .foregroundColor(.secondary)

            if !rating.categories.isEmpty {
                HStack {
                    ForEach(rating.categories) { category in
                        HStack(spacing: 2) {
                            Image(systemName: category.iconName)
                                .font(.caption2)
                            Text(category.displayName)
                                .font(.caption2)
                        }
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(category.color.opacity(0.1))
                        .foregroundColor(category.color)
                        .cornerRadius(8)
                    }
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}

struct FratReactionsSection: View {
    let reactions: [Reaction]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Reactions (\(reactions.count))")
                .font(.headline)
                .padding(.horizontal)

            // Top emojis summary
            let topEmojis = Reaction.getTopEmojis(from: reactions)
            if !topEmojis.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Most Popular")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    HStack {
                        ForEach(topEmojis.prefix(8), id: \.emoji) { emoji, count in
                            HStack(spacing: 2) {
                                Text(emoji)
                                    .font(.title2)
                                Text("\(count)")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.secondary.opacity(0.1))
                            .cornerRadius(12)
                        }
                    }
                }
                .padding(.horizontal)
            }

            // Recent reactions
            ForEach(reactions.prefix(20)) { reaction in
                HStack {
                    Text(reaction.emoji)
                        .font(.title2)

                    Text(reaction.userName)
                        .font(.subheadline)

                    Spacer()

                    Text(reaction.relativeTime)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)
            }
        }
    }
}
