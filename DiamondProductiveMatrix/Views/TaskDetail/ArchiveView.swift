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
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.Theme.smallButtonLabel)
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
                .font(.Theme.body)
                .foregroundStyle(Color.Text.onAccent)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
            
            if let completedAt = task.completedAt {
                Text("Completed on \(DateFormatter.taskDateFormatter.string(from: completedAt))")
                    .font(.Theme.caption)
                    .foregroundStyle(Color.Text.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(DesignTokens.Spacing.md)
        .background(task.quadrant.colors.base)
        .cornerRadius(DesignTokens.CornerRadius.md)
    }
}

#Preview("ArchiveView") {
    NavigationStack {
        ArchiveView(quadrant: .urgentImportant)
            .environment(TaskManager())
    }
}
