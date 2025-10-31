import SwiftUI

struct FratsView: View {
    @EnvironmentObject var mockStore: SimpleMockStore
    @State private var searchText = ""
    @State private var selectedSort: SortOption = .rating

    enum SortOption: String, CaseIterable {
        case rating = "Rating"
        case members = "Members"
        case name = "Name"
        case founded = "Founded"

        var sortDescriptor: SortDescriptor<Frat> {
            switch self {
            case .rating:
                return SortDescriptor(\.averageRating, order: .reverse)
            case .members:
                return SortDescriptor(\.memberCount, order: .reverse)
            case .name:
                return SortDescriptor(\.displayName)
            case .founded:
                return SortDescriptor(\.foundedYear, order: .reverse)
            }
        }
    }

    var filteredAndSortedFrats: [Frat] {
        let filtered = mockStore.frats.filter { frat in
            searchText.isEmpty || frat.displayName.localizedCaseInsensitiveContains(searchText) ||
            frat.description.localizedCaseInsensitiveContains(searchText)
        }

        return filtered.sorted(using: selectedSort.sortDescriptor)
    }

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 16) {
                    // Search and filter bar
                    HStack {
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.secondary)
                            TextField("Search fraternities...", text: $searchText)
                                .textFieldStyle(PlainTextFieldStyle())
                        }
                        .padding(12)
                        .background(Color(.systemGray6))
                        .cornerRadius(12)

                        Menu {
                            ForEach(SortOption.allCases, id: \.self) { option in
                                Button(option.rawValue) {
                                    selectedSort = option
                                }
                            }
                        } label: {
                            HStack {
                                Text(selectedSort.rawValue)
                                    .font(.subheadline)
                                Image(systemName: "chevron.down")
                                    .font(.caption)
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                        }
                    }
                    .padding(.horizontal)

                    // Frats list
                    LazyVStack(spacing: 16) {
                        ForEach(filteredAndSortedFrats) { frat in
                            NavigationLink(destination: FratDetailView(frat: frat)) {
                                FratCard(
                                    frat: frat,
                                    members: mockStore.members.filter { $0.fratId == frat.id },
                                    ratings: mockStore.ratings.filter { $0.fratId == frat.id },
                                    reactions: mockStore.reactions.filter { $0.fratId == frat.id }
                                )
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .navigationTitle("Fraternities")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Reset") {
                        mockStore.resetData()
                    }
                }
            }
        }
    }

    private func resetData() {
        // This would regenerate the mock data if needed
    }
}
