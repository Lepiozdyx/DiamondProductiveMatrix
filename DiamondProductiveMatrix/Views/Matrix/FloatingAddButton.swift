import SwiftUI

struct FloatingAddButton: View {
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 2) {
                Image(systemName: "plus")
                    .font(.Theme.screenTitle)
                    .foregroundStyle(Color.Text.onAccent)
                    
                
                Text("New task")
                    .font(.Theme.smallButtonLabel)
                    .foregroundStyle(Color.Text.primary)
            }
            .frame(width: 92, height: 92)
            .background(
                Rectangle()
                    .fill(Color.Accent.brandBlueDark)
                    .cornerRadius(DesignTokens.CornerRadius.xs)
                    .overlay {
                        Rectangle()
                            .fill(Color.Accent.brandBlue)
                            .cornerRadius(DesignTokens.CornerRadius.xs)
                            .padding(8)
                    }
                    .rotationEffect(.degrees(45))
            )
            .floatingActionShadow()
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    FloatingAddButton(action: {})
}

