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
    
    var description: String {
        switch self {
        case .urgentImportant:
            return "What 3 tasks will make the day successful?"
        case .notUrgentImportant:
            return "Invest in the future."
        case .urgentNotImportant:
            return "If <2 min - do it now!"
        case .notUrgentNotImportant:
            return "Minimize or remove!"
        }
    }
    
    var icon: String {
        switch self {
        case .urgentImportant:
            return "ui_Icon"
        case .notUrgentImportant:
            return "nui_Icon"
        case .urgentNotImportant:
            return "uni_Icon"
        case .notUrgentNotImportant:
            return "nuni_Icon"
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


