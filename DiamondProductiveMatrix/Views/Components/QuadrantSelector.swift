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
            HStack(spacing: DesignTokens.Spacing.sm) {
                Image(quadrant.icon)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 25)
                    .foregroundStyle(Color.Text.primary)
                
                Text(quadrant.title)
                    .font(.Theme.pillLabel)
                    .foregroundStyle(Color.Text.primary)
                
                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: 50)
            .padding(DesignTokens.Spacing.md)
            .background(quadrant.colors.base)
            .cornerRadius(DesignTokens.CornerRadius.lg)
            .overlay(
                RoundedRectangle(cornerRadius: DesignTokens.CornerRadius.lg)
                    .stroke(
                        quadrant.colors.border,
                        lineWidth: isSelected ? 4 : 1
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

