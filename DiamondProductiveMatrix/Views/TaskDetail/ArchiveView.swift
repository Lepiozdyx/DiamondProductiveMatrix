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

struct MoveTaskSheet: View {
    @Environment(\.dismiss) private var dismiss
    let task: Task
    let currentQuadrant: Quadrant
    let onMove: (Quadrant) -> Void
    
    @State private var selectedQuadrant: Quadrant?
    
    var body: some View {
        ZStack {
            Color.Background.root.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: DesignTokens.Spacing.xl) {
                HStack {
                    DiamondButton(icon: "xmark") {
                        dismiss()
                    }
                    
                    Spacer()
                    
                    Text("MOVE TASK")
                        .font(.Theme.sectionSubtitle)
                        .foregroundStyle(Color.Text.primary)
                }
                
                VStack(alignment: .leading, spacing: DesignTokens.Spacing.md) {
                    Text("Select new quadrant")
                        .font(.Theme.body)
                        .foregroundStyle(Color.Text.secondary)
                    
                    QuadrantSelector(selectedQuadrant: $selectedQuadrant)
                }
                
                Spacer()
                
                Button(action: moveTask) {
                    Text("Move")
                        .font(.Theme.primaryButtonLabel)
                        .foregroundStyle(Color.Text.onAccent)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(selectedQuadrant != nil ? Color.Accent.brandBlue : Color.State.disabled)
                        .cornerRadius(DesignTokens.CornerRadius.md)
                        .cardShadow()
                }
                .disabled(selectedQuadrant == nil)
                .buttonStyle(.plain)
            }
            .padding(DesignTokens.Layout.horizontalPadding)
            .padding(.top, DesignTokens.Layout.verticalPaddingTop)
            .padding(.bottom, DesignTokens.Layout.verticalPaddingBottom)
        }
        .gradientBackground()
    }
    
    private func moveTask() {
        guard let newQuadrant = selectedQuadrant else { return }
        onMove(newQuadrant)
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

#Preview("MoveTaskSheet") {
    MoveTaskSheet(
        task: Task(title: "Sample task", quadrant: .urgentImportant),
        currentQuadrant: .urgentImportant,
        onMove: { _ in }
    )
}

