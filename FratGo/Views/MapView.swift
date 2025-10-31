import SwiftUI

struct MapView: View {
    @State private var mapPins: [MapPin] = []
    @State private var friendLocations: [FriendLocation] = []
    @State private var meetHerePin: MapPin?
    @State private var selectedShareLevel: ShareLevel = .exact
    @State private var showShareLevelPicker = false

    // Mock map dimensions (representing a 500x400 coordinate system)
    private let mapWidth: CGFloat = 500
    private let mapHeight: CGFloat = 400

    var body: some View {
        NavigationView {
            ZStack {
                // Gradient map background
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color.blue.opacity(0.3),
                        Color.green.opacity(0.4),
                        Color.yellow.opacity(0.3),
                        Color.orange.opacity(0.4)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .overlay {
                    // Map grid overlay for visual reference
                    MapGridOverlay(width: mapWidth, height: mapHeight)
                }

                // Map pins and friend dots
                ZStack {
                    // Frat and event pins
                    ForEach(mapPins) { pin in
                        if pin.pinType != .meetHere {
                            MapPinView(pin: pin)
                                .position(pin.location)
                        }
                    }

                    // Friend location dots
                    ForEach(friendLocations) { friend in
                        FriendDotView(friend: friend)
                            .position(friend.displayLocation)
                    }

                    // Meet Here pin (if set)
                    if let meetHerePin = meetHerePin {
                        MeetHerePinView(pin: meetHerePin)
                            .position(meetHerePin.location)
                    }
                }

                // Controls overlay
                VStack {
                    Spacer()

                    HStack {
                        Spacer()

                        // Share level picker
                        Menu {
                            ForEach(ShareLevel.allCases) { level in
                                Button(level.displayName) {
                                    selectedShareLevel = level
                                    updateFriendVisibility()
                                }
                            }
                        } label: {
                            HStack {
                                Image(systemName: selectedShareLevel.icon)
                                    .foregroundColor(selectedShareLevel.color)
                                Text(selectedShareLevel.displayName)
                                    .font(.subheadline)
                                    .foregroundColor(.primary)
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Color(.systemBackground).opacity(0.9))
                            .cornerRadius(20)
                            .shadow(radius: 4)
                        }

                        // Add Meet Here button
                        Button(action: addMeetHerePin) {
                            Image(systemName: "plus.circle.fill")
                                .font(.title2)
                                .foregroundColor(.purple)
                                .padding(8)
                                .background(Color.white.opacity(0.9))
                                .clipShape(Circle())
                                .shadow(radius: 4)
                        }
                        .padding(.trailing)
                    }
                    .padding(.bottom, 20)
                }
            }
            .navigationTitle("Campus Map")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Refresh") {
                        loadMapData()
                    }
                }
            }
            .onAppear {
                loadMapData()
            }
        }
    }

    private func loadMapData() {
        // Load frat pins
        mapPins = MapPin.mockMapPins()

        // Load event pins
        let eventPins = MapPin.mockEventPins()
        mapPins.append(contentsOf: eventPins)

        // Load friend locations
        friendLocations = FriendLocation.mockFriendLocations()
    }

    private func addMeetHerePin() {
        // Add meet here pin at center of map
        let centerLocation = CGPoint(x: mapWidth / 2, y: mapHeight / 2)
        meetHerePin = MapPin.meetHerePin(at: centerLocation)
    }

    private func updateFriendVisibility() {
        // Update which friends are visible based on share level
        // This is handled by the FriendDotView's isVisible property
    }
}

struct MapGridOverlay: View {
    let width: CGFloat
    let height: CGFloat

    var body: some View {
        GeometryReader { geometry in
            Path { path in
                // Draw horizontal grid lines
                for y in stride(from: 0, to: height, by: 50) {
                    path.move(to: CGPoint(x: 0, y: y))
                    path.addLine(to: CGPoint(x: width, y: y))
                }

                // Draw vertical grid lines
                for x in stride(from: 0, to: width, by: 50) {
                    path.move(to: CGPoint(x: x, y: 0))
                    path.addLine(to: CGPoint(x: x, y: height))
                }
            }
            .stroke(Color.white.opacity(0.3), lineWidth: 1)
        }
    }
}

// Map container view that fits the mock map dimensions
struct MapContainer: View {
    let content: (CGSize) -> AnyView

    var body: some View {
        GeometryReader { geometry in
            content(CGSize(width: 500, height: 400))
                .frame(width: geometry.size.width, height: geometry.size.height)
        }
    }
}
