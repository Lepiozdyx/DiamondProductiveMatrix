import SwiftUI

struct DiamondButton: View {
    let icon: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(Color.Text.onAccent)
                .frame(width: 35, height: 35)
                .background(
                    Rectangle()
                        .fill(Color.Accent.brandBlue)
                        .cornerRadius(DesignTokens.CornerRadius.xs)
                        .rotationEffect(.degrees(45))
                )
                .cardShadow()
        }
    }
}

#Preview {
    DiamondButton(icon: "trash", action: {})
}
