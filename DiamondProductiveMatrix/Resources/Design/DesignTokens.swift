import SwiftUI

enum DesignTokens {
    enum Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let xl: CGFloat = 24
        static let xxl: CGFloat = 32
        static let betweenSections: CGFloat = 24
        static let betweenCards: CGFloat = 12
    }
    
    enum CornerRadius {
        static let xs: CGFloat = 6
        static let sm: CGFloat = 10
        static let md: CGFloat = 14
        static let lg: CGFloat = 18
        static let pill: CGFloat = 999
    }
    
    enum BorderWidth {
        static let card: CGFloat = 2
        static let button: CGFloat = 0
        static let input: CGFloat = 0
    }
    
    enum Shadow {
        struct Style {
            let color: Color
            let radius: CGFloat
            let x: CGFloat
            let y: CGFloat
        }
        
        static let card = Style(
            color: Color(red: 0, green: 0, blue: 0, opacity: 0.45),
            radius: 18,
            x: 0,
            y: 10
        )
        
        static let floatingAction = Style(
            color: Color(red: 0, green: 0, blue: 0, opacity: 0.55),
            radius: 24,
            x: 0,
            y: 14
        )
    }
    
    enum Grid {
        static let matrixColumns: Int = 2
        static let columnSpacing: CGFloat = 16
        static let rowSpacing: CGFloat = 16
        static let cardAspectRatio: CGFloat = 0.85
    }
    
    enum Layout {
        static let horizontalPadding: CGFloat = 24
        static let verticalPaddingTop: CGFloat = 24
        static let verticalPaddingBottom: CGFloat = 24
        static let maxContentWidth: CGFloat = 600
    }
}


