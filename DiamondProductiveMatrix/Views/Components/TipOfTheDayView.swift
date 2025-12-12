import SwiftUI

struct TipOfTheDayView: View {
    let tip: Tip
    
    var body: some View {
        HStack(alignment: .top, spacing: DesignTokens.Spacing.md) {
            Image(systemName: "sparkles")
                .font(.system(size: 20))
                .foregroundStyle(Color.Accent.brandBlue)
            
            Text(tip.text)
                .font(.Theme.body)
                .foregroundStyle(Color.Text.primary)
                .lineLimit(3)
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(DesignTokens.Spacing.lg)
        .background(Color.Background.card)
        .cornerRadius(DesignTokens.CornerRadius.lg)
        .overlay(
            RoundedRectangle(cornerRadius: DesignTokens.CornerRadius.lg)
                .stroke(Color.Accent.brandBlue, lineWidth: 1)
        )
    }
}

#Preview {
    TipOfTheDayView(tip: Tip(
        id: "preview",
        text: "Focus on 'Not Urgent + Important' tasks to prevent future crises and build long-term success."
    ))
    .padding()
}

