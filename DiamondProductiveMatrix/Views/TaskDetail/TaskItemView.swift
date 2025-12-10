import SwiftUI

struct TaskItemView: View {
    let task: Task
    let onMove: () -> Void
    let onComplete: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.md) {
            Text(task.title)
                .font(.Theme.body)
                .foregroundStyle(Color.Text.onAccent)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
            
            Text("Created on \(DateFormatter.taskDateFormatter.string(from: task.createdAt))")
                .font(.Theme.pillLabel)
                .foregroundStyle(Color.Text.secondary)
            
            Rectangle()
                .frame(maxWidth: .infinity)
                .frame(height: 1)
            
            HStack(spacing: DesignTokens.Spacing.sm) {
                Button(action: onMove) {
                    HStack(spacing: 2) {
                        Text("Move task")
                            .font(.Theme.smallButtonLabel)
                            .foregroundStyle(Color.Text.primary)
                            .frame(maxWidth: .infinity)
                        
                        Image(systemName: "chevron.right")
                            .font(.Theme.tabBarLabel)
                            .foregroundStyle(Color.Text.onAccent)
                            .frame(width: 15, height: 15)
                            .background(
                                Rectangle()
                                    .fill(Color.Accent.brandBlueDark)
                                    .cornerRadius(4)
                                    .overlay {
                                        Rectangle()
                                            .fill(Color.Accent.brandBlue)
                                            .cornerRadius(2)
                                            .padding(2)
                                    }
                                    .rotationEffect(.degrees(45))
                            )
                    }
                    .padding(DesignTokens.Spacing.sm)
                    .background(.ultraThinMaterial)
                    .cornerRadius(DesignTokens.CornerRadius.sm)
                }
                .buttonStyle(.plain)
                
                Spacer()
                
                Button(action: onComplete) {
                    HStack(spacing: 2) {
                        Text("Complete task")
                            .font(.Theme.smallButtonLabel)
                            .foregroundStyle(Color.Text.primary)
                            .frame(maxWidth: .infinity)
                        
                        Image(systemName: "chevron.right")
                            .font(.Theme.tabBarLabel)
                            .foregroundStyle(Color.Text.onAccent)
                            .frame(width: 15, height: 15)
                            .background(
                                Rectangle()
                                    .fill(Color.Accent.brandBlueDark)
                                    .cornerRadius(4)
                                    .overlay {
                                        Rectangle()
                                            .fill(Color.Accent.brandBlue)
                                            .cornerRadius(2)
                                            .padding(2)
                                    }
                                    .rotationEffect(.degrees(45))
                            )
                    }
                    .padding(DesignTokens.Spacing.sm)
                    .background(.ultraThinMaterial)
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

