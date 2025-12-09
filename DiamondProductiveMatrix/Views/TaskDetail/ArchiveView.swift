import SwiftUI

struct ArchiveView: View {
    @Environment(TaskManager.self) private var taskManager
    @Environment(\.dismiss) private var dismiss
    
    let quadrant: Quadrant
    @State private var viewModel: TaskDetailViewModel
    
    init(quadrant: Quadrant) {
        self.quadrant = quadrant
        _viewModel = State(initialValue: TaskDetailViewModel(taskManager: TaskManager(), quadrant: quadrant))
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: DesignTokens.Spacing.betweenCards) {
                if viewModel.completedTasks().isEmpty {
                    VStack(spacing: DesignTokens.Spacing.lg) {
                        Image(systemName: "archivebox")
                            .font(.system(size: 48))
                            .foregroundStyle(Color.Text.muted)
                        
                        Text("No completed tasks")
                            .font(.Theme.body)
                            .foregroundStyle(Color.Text.muted)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 100)
                } else {
                    ForEach(viewModel.completedTasks()) { task in
                        ArchiveTaskItemView(task: task)
                    }
                }
            }
            .padding(DesignTokens.Layout.horizontalPadding)
            .padding(.top, DesignTokens.Spacing.lg)
        }
        .gradientBackground()
        .navigationTitle("Archive")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                DiamondButton(icon: "chevron.left") {
                    dismiss()
                }
            }
        }
        .onAppear {
            viewModel.taskManager = taskManager
        }
    }
}

struct ArchiveTaskItemView: View {
    let task: Task
    
    var body: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.md) {
            Text(task.title)
                .font(.Theme.pillLabel)
                .foregroundStyle(Color.Text.onAccent)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
            
            if let completedAt = task.completedAt {
                Text("Completed on \(DateFormatter.taskDateFormatter.string(from: completedAt))")
                    .font(.Theme.caption)
                    .foregroundStyle(Color.Text.muted)
            }
            
            HStack {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.Accent.success)
                
                Text("Completed")
                    .font(.Theme.caption)
                    .foregroundStyle(Color.Accent.success)
            }
        }
        .padding(DesignTokens.Spacing.md)
        .background(task.quadrant.colors.baseHighlight)
        .cornerRadius(DesignTokens.CornerRadius.md)
    }
}

#Preview("ArchiveView") {
    NavigationStack {
        ArchiveView(quadrant: .urgentImportant)
            .environment(TaskManager())
    }
}

#Preview("ArchiveTaskItemView") {
    VStack(spacing: 16) {
        ArchiveTaskItemView(
            task: Task(
                title: "Complete project documentation",
                quadrant: .urgentImportant,
                completedAt: Date(),
                isCompleted: true
            )
        )
        
        ArchiveTaskItemView(
            task: Task(
                title: "Review and refactor code",
                quadrant: .notUrgentImportant,
                completedAt: Date().addingTimeInterval(-86400),
                isCompleted: true
            )
        )
    }
    .padding()
    .gradientBackground()
}

