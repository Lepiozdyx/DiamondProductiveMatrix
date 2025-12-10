import SwiftUI

extension Color {
    enum Background {
        static let root = Color(hex: "#05060B")
        static let rootAlt = Color(hex: "#101522")
        static let card = Color(hex: "#2E2E2F")
        static let cardElevated = Color(hex: "#1F232E")
        static let input = Color(hex: "#2E2E2F")
        static let tabBar = Color(hex: "#181B23")
    }
    
    enum Text {
        static let primary = Color(hex: "#FFFFFF")
        static let secondary = Color(hex: "#C4CCD8")
        static let muted = Color(hex: "#8C93A1")
        static let onAccent = Color(hex: "#FFFFFF")
        static let onDanger = Color(hex: "#FFFFFF")
        static let onWarning = Color(hex: "#101010")
        static let onDisabled = Color(hex: "#6F727A")
    }
    
    enum Accent {
        static let brandBlue = Color(hex: "#0090DE")
        static let brandBlueDark = Color(hex: "#006CA7")
        static let brandYellow = Color(hex: "#FFE100")
        static let success = Color(hex: "#32D74B")
        static let danger = Color(hex: "#FF453A")
        static let info = Color(hex: "#0A84FF")
    }
    
    enum State {
        static let disabled = Color(hex: "#4A4D55")
        static let divider = Color(hex: "#2C3038")
        static let shadowSoft = Color(red: 0, green: 0, blue: 0, opacity: 0.35)
    }
    
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

struct QuadrantColors {
    let base: Color
    let baseHighlight: Color
    let border: Color
    let pill: Color
}

extension QuadrantColors {
    static let urgentImportant = QuadrantColors(
        base: Color(hex: "#832727").opacity(0.5),
        baseHighlight: Color(hex: "#A82024"),
        border: Color(hex: "#832727"),
        pill: Color(hex: "#732F31")
    )
    
    static let notUrgentImportant = QuadrantColors(
        base: Color(hex: "#00CCFF").opacity(0.5),
        baseHighlight: Color(hex: "#007FA5"),
        border: Color(hex: "#00CCFF"),
        pill: Color(hex: "#04657E")
    )
    
    static let urgentNotImportant = QuadrantColors(
        base: Color(hex: "#FFE100").opacity(0.5),
        baseHighlight: Color(hex: "#B88C00"),
        border: Color(hex: "#FFE100"),
        pill: Color(hex: "#AD9E28")
    )
    
    static let notUrgentNotImportant = QuadrantColors(
        base: Color(hex: "#5F6166").opacity(0.7),
        baseHighlight: Color(hex: "#7A7D82"),
        border: Color(hex: "#5F6166"),
        pill: Color(hex: "#727274")
    )
}


