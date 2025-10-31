//
//  ContentView.swift
//  FratGo
//
//  Created by Charvi Bansal on 10/1/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var mockStore = SimpleMockStore()
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            TonightSimpleView()
                .tabItem {
                    Image(systemName: "star.fill")
                    Text("Tonight")
                }
                .tag(0)
            
            MapView()
                .tabItem {
                    Image(systemName: "map.fill")
                    Text("Map")
                }
                .tag(1)

            FratsView()
                .tabItem {
                    Image(systemName: "building.2.fill")
                    Text("Frats")
                }
                .tag(2)

            ScrapbookSimpleView()
                .tabItem {
                    Image(systemName: "photo.fill")
                    Text("Scrapbook")
                }
                .tag(3)
            
            NotificationsSimpleView()
                .tabItem {
                    Image(systemName: "bell.fill")
                    Text("Notifications")
                }
                .tag(3)
            
            ProfileSimpleView()
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Profile")
                }
                .tag(4)
        }
        .accentColor(Color(hex: "#7D3AC1"))
        .environmentObject(mockStore)
    }
}

// MARK: - Simple Views

struct TonightSimpleView: View {
    @EnvironmentObject var mockStore: SimpleMockStore
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(mockStore.tonightEvents) { event in
                        SimpleEventCard(event: event)
                    }
                }
                .padding()
            }
            .navigationTitle("Tonight")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Reset") {
                        mockStore.resetData()
                    }
                }
            }
        }
    }
}

struct SimpleEventCard: View {
    let event: SimpleEvent
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(event.title)
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    Text(event.fratName)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                StatusBadgeSimple(status: event.status)
            }
            
            HStack {
                Image(systemName: "clock")
                    .foregroundColor(.secondary)
                Text(event.timeDisplay)
                    .font(.footnote)
                    .foregroundColor(.secondary)
                
                Spacer()
                
                Text("\(event.headcount)/\(event.capacity)")
                    .font(.footnote)
                    .foregroundColor(.secondary)
            }
            
            ProgressView(value: Double(event.headcount), total: Double(event.capacity))
                .progressViewStyle(LinearProgressViewStyle(tint: event.status.color))
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.08), radius: 16, x: 0, y: 8)
    }
}

struct StatusBadgeSimple: View {
    let status: EventStatusType
    
    var body: some View {
        HStack(spacing: 4) {
            Circle()
                .fill(status.color)
                .frame(width: 6, height: 6)
            
            Text(status.shortDisplayText)
                .font(.caption)
                .fontWeight(.medium)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(status.backgroundColor)
        .cornerRadius(12)
    }
}

// MARK: - Placeholder Views

struct ScrapbookSimpleView: View {
    var body: some View {
        NavigationView {
            VStack {
                Text("Scrapbook")
                    .font(.title)
                Text("Photo memories coming soon...")
                    .foregroundColor(.secondary)
            }
            .navigationTitle("Scrapbook")
        }
    }
}

struct NotificationsSimpleView: View {
    var body: some View {
        NavigationView {
            VStack {
                Text("Notifications")
                    .font(.title)
                Text("Real-time updates coming soon...")
                    .foregroundColor(.secondary)
            }
            .navigationTitle("Notifications")
        }
    }
}

struct ProfileSimpleView: View {
    var body: some View {
        NavigationView {
            VStack {
                Text("Profile")
                    .font(.title)
                Text("User profile coming soon...")
                    .foregroundColor(.secondary)
            }
            .navigationTitle("Profile")
        }
    }
}

// MARK: - Simple Models

struct SimpleEvent: Identifiable {
    let id = UUID()
    let title: String
    let fratName: String
    let status: EventStatusType
    let headcount: Int
    let capacity: Int
    let startTime: Date
    
    var timeDisplay: String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: startTime)
    }
}

// MARK: - Simple Mock Store

@MainActor
class SimpleMockStore: ObservableObject {
    @Published var tonightEvents: [SimpleEvent] = []
    @Published var frats: [Frat] = []
    @Published var members: [Member] = []
    @Published var ratings: [Rating] = []
    @Published var reactions: [Reaction] = []

    init() {
        generateEvents()
        generateFrats()
        startSimulation()
    }
    
    private func generateEvents() {
        let eventTitles = [
            "Spring Formal 2024", "Thursday Night Mixer", "Rooftop Party",
            "Pool Party Bash", "Karaoke Night", "Game Day Tailgate"
        ]

        let fratNames = [
            "Alpha Beta Gamma", "Delta Epsilon Zeta", "Kappa Lambda Mu",
            "Sigma Phi Omega", "Theta Chi Psi", "Beta Gamma Delta"
        ]

        tonightEvents = eventTitles.enumerated().map { index, title in
            SimpleEvent(
                title: title,
                fratName: fratNames[index % fratNames.count],
                status: [.open, .capping, .capped].randomElement()!,
                headcount: Int.random(in: 20...150),
                capacity: Int.random(in: 80...200),
                startTime: Date().addingTimeInterval(Double.random(in: -3600...14400))
            )
        }
    }

    private func generateFrats() {
        frats = Frat.mockFrats

        // Generate members for each frat
        for frat in frats {
            let fratMembers = Member.mockMembers(for: frat.id)
            members.append(contentsOf: fratMembers)

            // Generate ratings for each frat
            let fratRatings = Rating.mockRatings(for: frat.id)
            ratings.append(contentsOf: fratRatings)

            // Generate reactions for each frat
            let fratReactions = Reaction.mockReactions(for: frat.id)
            reactions.append(contentsOf: fratReactions)
        }
    }
    
    private func startSimulation() {
        Timer.scheduledTimer(withTimeInterval: 10.0, repeats: true) { _ in
            Task { @MainActor in
                self.updateEventStatuses()
            }
        }
    }
    
    private func updateEventStatuses() {
        for index in tonightEvents.indices {
            let event = tonightEvents[index]
            let capacityRatio = Double(event.headcount) / Double(event.capacity)
            
            // Simulate headcount changes
            let change = Int.random(in: -2...5)
            let newHeadcount = max(0, min(event.capacity, event.headcount + change))
            let newCapacityRatio = Double(newHeadcount) / Double(event.capacity)
            
            // Determine new status
            let newStatus: EventStatusType
            if newCapacityRatio >= 0.95 {
                newStatus = .capped
            } else if newCapacityRatio >= 0.75 {
                newStatus = .capping
            } else {
                newStatus = .open
            }
            
            tonightEvents[index] = SimpleEvent(
                title: event.title,
                fratName: event.fratName,
                status: newStatus,
                headcount: newHeadcount,
                capacity: event.capacity,
                startTime: event.startTime
            )
        }
    }
    
    func resetData() {
        generateEvents()
    }
}

// MARK: - Color Extension

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

#Preview {
    ContentView()
}
