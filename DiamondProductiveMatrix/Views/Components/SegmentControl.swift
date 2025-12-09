import SwiftUI

struct SegmentControl: View {
    @Binding var selectedPeriod: StatisticsPeriod
    
    var body: some View {
        HStack(spacing: DesignTokens.Spacing.lg) {
            SegmentButton(
                title: "WEEK",
                isSelected: selectedPeriod == .week
            ) {
                selectedPeriod = .week
            }
            
            SegmentButton(
                title: "MONTH",
                isSelected: selectedPeriod == .month
            ) {
                selectedPeriod = .month
            }
        }
        .frame(height: 44)
    }
}

struct SegmentButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.Theme.smallButtonLabel)
                .foregroundStyle(isSelected ? Color.Text.onAccent : Color.Text.secondary)
                .frame(maxWidth: .infinity)
                .frame(height: 44)
                .background(isSelected ? Color.clear : Color.Background.card)
                .cornerRadius(DesignTokens.CornerRadius.md)
                .overlay(
                    RoundedRectangle(cornerRadius: DesignTokens.CornerRadius.md)
                        .stroke(
                            isSelected ? Color.Accent.brandBlue : Color.clear,
                            lineWidth: isSelected ? 2 : 0
                        )
                )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    SegmentControl(selectedPeriod: .constant(StatisticsPeriod.week))
        .padding()
        .gradientBackground()
}


