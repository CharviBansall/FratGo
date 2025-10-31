import SwiftUI

enum EventStatusType: String, Codable, CaseIterable, Identifiable, Sendable {
    case open = "open"
    case capping = "capping"
    case capped = "capped"
    case dead = "dead"
    case raided = "raided"
    
    var id: String { rawValue }
    
    // MARK: - Display Properties
    
    var displayText: String {
        switch self {
        case .open: return "Open"
        case .capping: return "Capping Soon"
        case .capped: return "At Capacity"
        case .dead: return "Ended"
        case .raided: return "Shut Down"
        }
    }
    
    var shortDisplayText: String {
        switch self {
        case .open: return "Open"
        case .capping: return "Capping"
        case .capped: return "Full"
        case .dead: return "Dead"
        case .raided: return "Raided"
        }
    }
    
    var description: String {
        switch self {
        case .open: return "Event is currently open and accepting attendees"
        case .capping: return "Event is approaching capacity, join soon"
        case .capped: return "Event has reached maximum capacity"
        case .dead: return "Event has ended or been cancelled"
        case .raided: return "Event was shut down by authorities"
        }
    }
    
    // MARK: - Visual Properties
    
    var color: Color {
        switch self {
        case .open: return Theme.Colors.success
        case .capping: return Theme.Colors.warning
        case .capped: return Theme.Colors.error
        case .dead: return Theme.Colors.textTertiary
        case .raided: return Theme.Colors.error
        }
    }
    
    var backgroundColor: Color {
        switch self {
        case .open: return Theme.Colors.success.opacity(0.1)
        case .capping: return Theme.Colors.warning.opacity(0.1)
        case .capped: return Theme.Colors.error.opacity(0.1)
        case .dead: return Theme.Colors.textTertiary.opacity(0.1)
        case .raided: return Theme.Colors.error.opacity(0.15)
        }
    }
    
    var gradient: LinearGradient {
        switch self {
        case .open:
            return LinearGradient(
                colors: [Theme.Colors.success, Theme.Colors.success.opacity(0.7)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .capping:
            return LinearGradient(
                colors: [Theme.Colors.warning, Theme.Colors.citrus],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .capped:
            return LinearGradient(
                colors: [Theme.Colors.error, Theme.Colors.error.opacity(0.8)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .dead:
            return LinearGradient(
                colors: [Theme.Colors.textTertiary, Theme.Colors.textTertiary.opacity(0.6)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .raided:
            return LinearGradient(
                colors: [Theme.Colors.error, Color.black.opacity(0.8)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
    }
    
    // MARK: - Icon Properties
    
    var iconName: String {
        switch self {
        case .open: return "door.left.hand.open"
        case .capping: return "hourglass.tophalf.filled"
        case .capped: return "person.3.fill"
        case .dead: return "moon.zzz"
        case .raided: return "exclamationmark.triangle.fill"
        }
    }
    
    var animatedIcon: String {
        switch self {
        case .open: return "figure.walk.motion"
        case .capping: return "timer"
        case .capped: return "person.crop.circle.fill.badge.xmark"
        case .dead: return "zzz"
        case .raided: return "exclamationmark.triangle.fill"
        }
    }
    
    // MARK: - State Properties
    
    var isActive: Bool {
        switch self {
        case .open, .capping: return true
        case .capped, .dead, .raided: return false
        }
    }
    
    var allowsNewAttendees: Bool {
        switch self {
        case .open: return true
        case .capping, .capped, .dead, .raided: return false
        }
    }
    
    var priority: Int {
        switch self {
        case .open: return 5
        case .capping: return 4
        case .capped: return 3
        case .dead: return 1
        case .raided: return 2
        }
    }
    
    // MARK: - Animation Properties
    
    var shouldPulse: Bool {
        switch self {
        case .open, .capping: return true
        case .capped, .dead, .raided: return false
        }
    }
    
    var pulseColor: Color {
        return color.opacity(0.3)
    }
}
