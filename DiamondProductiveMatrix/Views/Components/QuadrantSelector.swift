import SwiftUI

struct QuadrantSelector: View {
    @Binding var selectedQuadrant: Quadrant?
    
    let columns = [
        GridItem(.flexible(), spacing: DesignTokens.Grid.columnSpacing),
        GridItem(.flexible(), spacing: DesignTokens.Grid.columnSpacing)
    ]
    
    var body: some View {
        LazyVGrid(columns: columns, spacing: DesignTokens.Grid.rowSpacing) {
            ForEach(Quadrant.allCases) { quadrant in
                QuadrantSelectorButton(
                    quadrant: quadrant,
                    isSelected: selectedQuadrant == quadrant
                ) {
                    selectedQuadrant = quadrant
                }
            }
        }
    }
}

struct QuadrantSelectorButton: View {
    let quadrant: Quadrant
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: DesignTokens.Spacing.sm) {
                Image(systemName: quadrant.icon)
                    .font(.system(size: 24))
                    .foregroundStyle(Color.Text.primary)
                
                VStack(spacing: 2) {
                    Text(quadrant.subtitle)
                        .font(.Theme.pillLabel)
                        .foregroundStyle(Color.Text.primary)
                    
                    Text(quadrant.description)
                        .font(.Theme.caption)
                        .foregroundStyle(Color.Text.muted)
                        .multilineTextAlignment(.center)
                        .lineLimit(2)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: 50)
            .padding(DesignTokens.Spacing.md)
            .background(quadrant.colors.base)
            .cornerRadius(DesignTokens.CornerRadius.lg)
            .overlay(
                RoundedRectangle(cornerRadius: DesignTokens.CornerRadius.lg)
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
    QuadrantSelector(selectedQuadrant: .constant(.urgentImportant))
        .padding()
        .gradientBackground()
}

