import SwiftUI

enum ShareLevel: String, CaseIterable, Identifiable {
    case exact = "exact"
    case fuzzed = "fuzzed"
    case off = "off"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .exact: return "Precise Location"
        case .fuzzed: return "Approximate Location"
        case .off: return "Location Hidden"
        }
    }

    var color: Color {
        switch self {
        case .exact: return .green
        case .fuzzed: return .orange
        case .off: return .gray
        }
    }

    var icon: String {
        switch self {
        case .exact: return "location.circle.fill"
        case .fuzzed: return "location.circle"
        case .off: return "location.slash.circle"
        }
    }
}
