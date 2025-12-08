import SwiftUI

struct QuadrantCardView: View {
    let quadrant: Quadrant
    let tasks: [Task]
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: DesignTokens.Spacing.sm) {
                HStack(spacing: DesignTokens.Spacing.sm) {
                    Image(systemName: quadrant.icon)
                        .font(.system(size: 18))
                        .foregroundStyle(quadrant.colors.border)
                    
                    Text(quadrant.subtitle)
                        .font(.Theme.sectionSubtitle)
                        .foregroundStyle(Color.Text.primary)
                }
                
                Text(quadrant.description)
                    .font(.Theme.caption)
                    .foregroundStyle(Color.Text.muted)
                    .lineLimit(2)
                
                Spacer()
                
                VStack(spacing: DesignTokens.Spacing.sm) {
                    ForEach(tasks.prefix(3)) { task in
                        TaskPillView(task: task)
                    }
                }
                
                Spacer()
                
                HStack {
                    Text("See More")
                        .font(.Theme.caption)
                        .foregroundStyle(Color.Text.secondary)
                    
                    Image(systemName: "chevron.right")
                        .font(.system(size: 10))
                        .foregroundStyle(Color.Text.secondary)
                }
            }
            .padding(DesignTokens.Spacing.lg)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .background(quadrant.colors.base)
            .cornerRadius(DesignTokens.CornerRadius.lg)
            .overlay(
                RoundedRectangle(cornerRadius: DesignTokens.CornerRadius.lg)
                    .stroke(quadrant.colors.border, lineWidth: DesignTokens.BorderWidth.card)
            )
            .cardShadow()
        }
        .buttonStyle(.plain)
    }
}
