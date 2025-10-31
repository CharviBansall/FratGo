import SwiftUI

struct MapPinView: View {
    let pin: MapPin
    @State private var isPulsing = false

    var body: some View {
        ZStack {
            // Pulsing ring for capping events
            if pin.isPulsing {
                Circle()
                    .stroke(pin.status?.color ?? .blue, lineWidth: 3)
                    .frame(width: 40, height: 40)
                    .scaleEffect(isPulsing ? 1.5 : 1.0)
                    .opacity(isPulsing ? 0.3 : 0.7)
                    .animation(
                        Animation.easeInOut(duration: 1.5)
                            .repeatForever(autoreverses: true),
                        value: isPulsing
                    )
            }

            // Main pin circle
            ZStack {
                Circle()
                    .fill(pin.status?.color ?? Color(hex: "#7D3AC1"))
                    .frame(width: pin.pinType.size, height: pin.pinType.size)

                Image(systemName: pin.pinType.icon)
                    .foregroundColor(.white)
                    .font(.system(size: pin.pinType.size * 0.6))
            }
            .shadow(color: .black.opacity(0.3), radius: 4, x: 0, y: 2)

            // Status indicator for events
            if let status = pin.status {
                Circle()
                    .fill(status.color)
                    .frame(width: 8, height: 8)
                    .offset(x: pin.pinType.size / 2 - 4, y: -pin.pinType.size / 2 + 4)
            }
        }
        .onAppear {
            if pin.isPulsing {
                isPulsing = true
            }
        }
        .onTapGesture {
            // Handle pin tap - could show details
        }
    }
}

struct FriendDotView: View {
    let friend: FriendLocation

    var body: some View {
        if friend.isVisible {
            ZStack {
                // Outer ring for fuzzed locations
                if friend.shareLevel == .fuzzed {
                    Circle()
                        .stroke(Color.orange.opacity(0.5), lineWidth: 2)
                        .frame(width: 20, height: 20)
                }

                // Main friend dot
                Circle()
                    .fill(friend.shareLevel.color)
                    .frame(width: friend.shareLevel == .fuzzed ? 12 : 16, height: friend.shareLevel == .fuzzed ? 12 : 16)

                // Last seen indicator
                Text(friend.timeSinceLastSeen)
                    .font(.system(size: 10))
                    .foregroundColor(.white)
                    .padding(.horizontal, 4)
                    .padding(.vertical, 2)
                    .background(Color.black.opacity(0.7))
                    .cornerRadius(8)
                    .offset(y: 20)
            }
            .onTapGesture {
                // Show friend details
            }
        }
    }
}

struct MeetHerePinView: View {
    let pin: MapPin
    @State private var showShareSheet = false

    var body: some View {
        ZStack {
            // Pulsing effect
            if pin.isPulsing {
                Circle()
                    .stroke(Color.purple, lineWidth: 3)
                    .frame(width: 50, height: 50)
                    .scaleEffect(1.2)
                    .opacity(0.3)
                    .animation(
                        Animation.easeInOut(duration: 2.0)
                            .repeatForever(autoreverses: true),
                        value: 1.2
                    )
            }

            // Main pin
            ZStack {
                Circle()
                    .fill(Color.purple)
                    .frame(width: pin.pinType.size + 4, height: pin.pinType.size + 4)

                Image(systemName: pin.pinType.icon)
                    .foregroundColor(.white)
                    .font(.system(size: pin.pinType.size * 0.6))
            }
            .shadow(color: .black.opacity(0.3), radius: 4, x: 0, y: 2)

            // Share button
            Button(action: {
                showShareSheet = true
            }) {
                Image(systemName: "square.and.arrow.up")
                    .foregroundColor(.white)
                    .font(.system(size: 12))
                    .padding(4)
                    .background(Color.purple.opacity(0.8))
                    .clipShape(Circle())
            }
            .offset(x: pin.pinType.size / 2, y: -pin.pinType.size / 2)
        }
        .sheet(isPresented: $showShareSheet) {
            ShareSheet(activityItems: ["Meet me here: https://maps.fratgo.app/meet/\(pin.id.uuidString.prefix(8))"])
        }
    }
}

// Simple share sheet for copying link to clipboard
struct ShareSheet: UIViewControllerRepresentable {
    let activityItems: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: activityItems, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
