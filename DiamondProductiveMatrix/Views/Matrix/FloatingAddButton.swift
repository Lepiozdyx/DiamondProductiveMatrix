import SwiftUI

struct FloatingAddButton: View {
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: "plus")
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(Color.Text.onAccent)
                    .frame(width: 96, height: 96)
                    .background(Color.Accent.brandBlue)
                    .clipShape(DiamondShape())
                    .floatingActionShadow()
                
                Text("New task")
                    .font(.Theme.smallButtonLabel)
                    .foregroundStyle(Color.Text.primary)
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ZStack {
        Color.Background.root
            .ignoresSafeArea()
        
        FloatingAddButton(action: {})
    }
}

