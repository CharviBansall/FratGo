import SwiftUI

struct MapPin: Identifiable {
    let id = UUID()
    let fratId: UUID?
    let eventId: UUID?
    let name: String
    let location: CGPoint
    let pinType: PinType
    let status: EventStatusType?
    let isPulsing: Bool

    var isFratPin: Bool { fratId != nil }
    var isEventPin: Bool { eventId != nil }

    enum PinType {
        case frat
        case event
        case meetHere

        var icon: String {
            switch self {
            case .frat: return "building.2.fill"
            case .event: return "star.circle.fill"
            case .meetHere: return "mappin.circle.fill"
            }
        }

        var size: CGFloat {
            switch self {
            case .frat: return 24
            case .event: return 20
            case .meetHere: return 22
            }
        }
    }

    // MARK: - Mock Data

    static func mockMapPins() -> [MapPin] {
        let fratNames = [
            "Alpha Beta Gamma", "Delta Epsilon Zeta", "Kappa Lambda Mu",
            "Sigma Phi Omega", "Theta Chi Psi", "Beta Gamma Delta"
        ]

        return fratNames.enumerated().map { index, name in
            // Distribute frats in a grid pattern across the map
            let row = index / 3
            let col = index % 3
            let baseX = CGFloat(120 + (col * 180))
            let baseY = CGFloat(80 + (row * 140))

            // Add some randomness to avoid perfect grid alignment
            let offsetX = CGFloat.random(in: -30...30)
            let offsetY = CGFloat.random(in: -20...20)

            let location = CGPoint(x: baseX + offsetX, y: baseY + offsetY)

            return MapPin(
                fratId: UUID(),
                eventId: nil,
                name: name,
                location: location,
                pinType: .frat,
                status: nil,
                isPulsing: false
            )
        }
    }

    static func mockEventPins() -> [MapPin] {
        [
            MapPin(
                fratId: nil,
                eventId: UUID(),
                name: "Spring Formal",
                location: CGPoint(x: 200, y: 150),
                pinType: .event,
                status: .open,
                isPulsing: false
            ),
            MapPin(
                fratId: nil,
                eventId: UUID(),
                name: "Thursday Mixer",
                location: CGPoint(x: 350, y: 200),
                pinType: .event,
                status: .capping,
                isPulsing: true  // Pulsing for capping status
            ),
            MapPin(
                fratId: nil,
                eventId: UUID(),
                name: "Rooftop Party",
                location: CGPoint(x: 280, y: 320),
                pinType: .event,
                status: .capped,
                isPulsing: false
            )
        ]
    }

    static func meetHerePin(at location: CGPoint) -> MapPin {
        MapPin(
            fratId: nil,
            eventId: nil,
            name: "Meet Here",
            location: location,
            pinType: .meetHere,
            status: nil,
            isPulsing: true
        )
    }
}
