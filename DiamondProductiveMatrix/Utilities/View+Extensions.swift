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
