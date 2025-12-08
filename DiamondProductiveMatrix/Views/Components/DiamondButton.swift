import SwiftUI

struct DiamondButton: View {
    let icon: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(Color.Text.onAccent)
                .frame(width: 36, height: 36)
                .background(Color.Accent.brandBlue)
                .clipShape(DiamondShape())
                .cardShadow()
        }
    }
}
