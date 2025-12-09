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
                        .lineLimit(1)
                }
                
                Text(quadrant.description)
                    .font(.Theme.caption)
                    .foregroundStyle(Color.Text.muted)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
                
                if tasks.isEmpty {
                    Spacer()
                } else {
                    VStack(spacing: DesignTokens.Spacing.xs) {
                        ForEach(tasks.prefix(3)) { task in
                            TaskPillView(task: task)
                        }
                    }
                    .padding(.top, DesignTokens.Spacing.xs)
                }
                
                Spacer(minLength: 8)
                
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
            .frame(maxWidth: .infinity, alignment: .topLeading)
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

#Preview {
    let tasks = [
        Task(title: "Complete project documentation", quadrant: .urgentImportant),
        Task(title: "Review code", quadrant: .urgentImportant),
        Task(title: "Team meeting", quadrant: .urgentImportant)
    ]
    
    return VStack(spacing: 16) {
        QuadrantCardView(
            quadrant: .urgentImportant,
            tasks: tasks,
            onTap: {}
        )
        .frame(height: 200)
        
        QuadrantCardView(
            quadrant: .notUrgentImportant,
            tasks: [],
            onTap: {}
        )
        .frame(height: 200)
    }
    .padding()
    .gradientBackground()
}

