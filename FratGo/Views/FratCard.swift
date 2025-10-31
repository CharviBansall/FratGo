import SwiftUI

struct FratCard: View {
    let frat: Frat
    let members: [Member]
    let ratings: [Rating]
    let reactions: [Reaction]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Header with frat info
            HStack(alignment: .top, spacing: 12) {
                // Frat emblem/logo placeholder
                ZStack {
                    Circle()
                        .fill(Color(hex: frat.colors.first ?? "#7D3AC1"))
                        .frame(width: 60, height: 60)

                    Text(frat.name.prefix(2))
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(frat.displayName)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .lineLimit(1)

                    Text(frat.chapter)
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    HStack(spacing: 4) {
                        Text(frat.ratingStars)
                            .font(.footnote)
                        Text(frat.ratingDescription)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }

                Spacer()

                // Member count badge
                HStack(spacing: 4) {
                    Image(systemName: "person.3.fill")
                        .foregroundColor(.secondary)
                    Text("\(frat.memberCount)")
                        .font(.caption)
                        .fontWeight(.medium)
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.secondary.opacity(0.1))
                .cornerRadius(12)
            }

            // Description
            Text(frat.description)
                .font(.body)
                .lineLimit(2)
                .foregroundColor(.secondary)

            // Stats row
            HStack(spacing: 16) {
                StatItem(
                    icon: "person.3.fill",
                    label: "Members",
                    value: "\(frat.memberCount)"
                )

                StatItem(
                    icon: "star.fill",
                    label: "Rating",
                    value: String(format: "%.1f", frat.averageRating)
                )

                StatItem(
                    icon: "hand.thumbsup.fill",
                    label: "Reactions",
                    value: "\(reactions.count)"
                )

                Spacer()
            }

            // Top reactions preview
            if !reactions.isEmpty {
                HStack {
                    Text("Recent:")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(Reaction.getRecentReactions(from: reactions, limit: 5), id: \.id) { reaction in
                                ReactionBadge(reaction: reaction)
                            }
                        }
                    }
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.08), radius: 16, x: 0, y: 8)
    }
}

struct StatItem: View {
    let icon: String
    let label: String
    let value: String

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
                .foregroundColor(.secondary)
                .frame(width: 16)

            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text(value)
                    .font(.caption)
                    .fontWeight(.medium)
            }
        }
    }
}

struct ReactionBadge: View {
    let reaction: Reaction

    var body: some View {
        HStack(spacing: 4) {
            Text(reaction.emoji)
                .font(.caption)
            Text(reaction.userName)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .padding(.horizontal, 6)
        .padding(.vertical, 3)
        .background(Color.secondary.opacity(0.1))
        .cornerRadius(10)
    }
}
