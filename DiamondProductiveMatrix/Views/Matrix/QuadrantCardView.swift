import SwiftUI

struct QuadrantCardView: View {
    private enum Constants {
        static let maxVisibleTasks = 4
    }
    
    let quadrant: Quadrant
    let tasks: [Task]
    let onTap: () -> Void
    
    private var visibleTasks: [Task] {
        Array(tasks.prefix(Constants.maxVisibleTasks))
    }
    
    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: DesignTokens.Spacing.sm) {
                HStack(spacing: DesignTokens.Spacing.sm) {
                    Image(quadrant.icon)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 25)
                        .foregroundStyle(quadrant.colors.border)
                    
                    Text(quadrant.title)
                        .font(.Theme.sectionSubtitle)
                        .foregroundStyle(Color.Text.primary)
                        .lineLimit(1)
                }
                
                Text(quadrant.description)
                    .font(.Theme.caption)
                    .foregroundStyle(Color.Text.muted)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
                
                if !visibleTasks.isEmpty {
                    VStack(spacing: DesignTokens.Spacing.xs) {
                        ForEach(visibleTasks) { task in
                            TaskPillView(task: task)
                        }
                    }
                    .padding(.top, DesignTokens.Spacing.xs)
                }
                
                Spacer(minLength: 0)
                
                HStack {
                    Text("See More")
                        .font(.Theme.caption)
                        .foregroundStyle(Color.Text.secondary)
                    
                    Image(systemName: "chevron.right")
                        .font(.Theme.tabBarLabel)
                        .foregroundStyle(Color.Text.onAccent)
                        .frame(width: 20, height: 20)
                        .background(
                            Rectangle()
                                .fill(Color.Accent.brandBlueDark)
                                .cornerRadius(4)
                                .overlay {
                                    Rectangle()
                                        .fill(Color.Accent.brandBlue)
                                        .cornerRadius(4)
                                        .padding(2)
                                }
                                .rotationEffect(.degrees(45))
                        )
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
        
        QuadrantCardView(
            quadrant: .notUrgentImportant,
            tasks: [],
            onTap: {}
        )
    }
    .padding()
    .gradientBackground()
}

