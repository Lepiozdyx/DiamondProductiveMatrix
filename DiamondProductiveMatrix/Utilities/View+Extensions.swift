import SwiftUI

extension View {
    func gradientBackground() -> some View {
        self.background(
            LinearGradient(
                colors: [
                    Color.Background.root,
                    Color.Background.root,
                    Color.Background.rootAlt
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
    }
    
    func cardShadow() -> some View {
        let style = DesignTokens.Shadow.card
        return self.shadow(
            color: style.color,
            radius: style.radius,
            x: style.x,
            y: style.y
        )
    }
    
    func floatingActionShadow() -> some View {
        let style = DesignTokens.Shadow.floatingAction
        return self.shadow(
            color: style.color,
            radius: style.radius,
            x: style.x,
            y: style.y
        )
    }
    
    func focusGlow(color: Color = Color.Accent.brandBlue) -> some View {
        self.shadow(
            color: color.opacity(0.45),
            radius: 18
        )
    }
    
    func dismissKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}

struct DiamondShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let halfWidth = rect.width / 2
        let halfHeight = rect.height / 2
        
        path.move(to: CGPoint(x: center.x, y: center.y - halfHeight))
        path.addLine(to: CGPoint(x: center.x + halfWidth, y: center.y))
        path.addLine(to: CGPoint(x: center.x, y: center.y + halfHeight))
        path.addLine(to: CGPoint(x: center.x - halfWidth, y: center.y))
        path.closeSubpath()
        
        return path
    }
}


