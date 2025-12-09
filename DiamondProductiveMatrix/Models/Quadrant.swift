import SwiftUI

enum Quadrant: String, Codable, CaseIterable, Identifiable {
    case urgentImportant
    case notUrgentImportant
    case urgentNotImportant
    case notUrgentNotImportant
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .urgentImportant:
            return "Urgent + Important"
        case .notUrgentImportant:
            return "Not Urgent + Important"
        case .urgentNotImportant:
            return "Urgent + Not Important"
        case .notUrgentNotImportant:
            return "Not Urgent + Not Important"
        }
    }
    
    var subtitle: String {
        switch self {
        case .urgentImportant:
            return "Do it now"
        case .notUrgentImportant:
            return "Schedule it"
        case .urgentNotImportant:
            return "Delegate it"
        case .notUrgentNotImportant:
            return "Delete it"
        }
    }
    
    var description: String {
        switch self {
        case .urgentImportant:
            return "Crises, burning deadlines"
        case .notUrgentImportant:
            return "Strategic planning, development"
        case .urgentNotImportant:
            return "Distractions, others' priorities"
        case .notUrgentNotImportant:
            return "Time wasters, trivial matters"
        }
    }
    
    var icon: String {
        switch self {
        case .urgentImportant:
            return "exclamationmark.triangle.fill"
        case .notUrgentImportant:
            return "diamond.fill"
        case .urgentNotImportant:
            return "bolt.fill"
        case .notUrgentNotImportant:
            return "questionmark.circle.fill"
        }
    }
    
    var colors: QuadrantColors {
        switch self {
        case .urgentImportant:
            return .urgentImportant
        case .notUrgentImportant:
            return .notUrgentImportant
        case .urgentNotImportant:
            return .urgentNotImportant
        case .notUrgentNotImportant:
            return .notUrgentNotImportant
        }
    }
}


