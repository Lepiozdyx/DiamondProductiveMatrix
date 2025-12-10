import SwiftUI

struct TaskItemView: View {
    let task: Task
    let onMove: () -> Void
    let onComplete: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.md) {
            Text(task.title)
                .font(.Theme.pillLabel)
                .foregroundStyle(Color.Text.onAccent)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
            
            Text("Created on \(DateFormatter.taskDateFormatter.string(from: task.createdAt))")
                .font(.Theme.caption)
                .foregroundStyle(Color.Text.muted)
            
            Rectangle()
                .frame(maxWidth: .infinity)
                .frame(height: 1)
            
            HStack(spacing: DesignTokens.Spacing.sm) {
                Button(action: onMove) {
                    Text("Move task")
                        .font(.Theme.smallButtonLabel)
                        .foregroundStyle(Color.Accent.brandBlue)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, DesignTokens.Spacing.sm)
                        .background(Color.Background.cardElevated)
                        .cornerRadius(DesignTokens.CornerRadius.sm)
                }
                .buttonStyle(.plain)
                
                Button(action: onComplete) {
                    Text("Complete task")
                        .font(.Theme.smallButtonLabel)
                        .foregroundStyle(Color.Accent.brandBlue)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, DesignTokens.Spacing.sm)
                        .background(Color.Background.cardElevated)
                        .cornerRadius(DesignTokens.CornerRadius.sm)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(DesignTokens.Spacing.md)
        .background(task.quadrant.colors.baseHighlight)
        .cornerRadius(DesignTokens.CornerRadius.md)
    }
}

#Preview {
    VStack(spacing: 16) {
        TaskItemView(
            task: Task(title: "Complete project documentation", quadrant: .urgentImportant),
            onMove: {},
            onComplete: {}
        )
        
        TaskItemView(
            task: Task(title: "Review code changes and provide feedback to the team", quadrant: .notUrgentImportant),
            onMove: {},
            onComplete: {}
        )
    }
    .padding()
}

