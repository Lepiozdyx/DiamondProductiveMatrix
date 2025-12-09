import SwiftUI

struct TaskListView: View {
    @Environment(TaskManager.self) private var taskManager
    @Environment(\.dismiss) private var dismiss
    
    let quadrant: Quadrant
    @State private var viewModel: TaskDetailViewModel
    @State private var showingArchive = false
    @State private var showingMoveSheet = false
    @State private var selectedTask: Task?
    
    init(quadrant: Quadrant) {
        self.quadrant = quadrant
        _viewModel = State(initialValue: TaskDetailViewModel(taskManager: TaskManager(), quadrant: quadrant))
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: DesignTokens.Spacing.betweenCards) {
                if viewModel.tasks().isEmpty {
                    VStack(spacing: DesignTokens.Spacing.lg) {
                        Image(systemName: "tray")
                            .font(.system(size: 48))
                            .foregroundStyle(Color.Text.muted)
                        
                        Text("No tasks yet")
                            .font(.Theme.body)
                            .foregroundStyle(Color.Text.muted)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 100)
                } else {
                    ForEach(viewModel.tasks()) { task in
                        TaskItemView(
                            task: task,
                            onMove: {
                                selectedTask = task
                                showingMoveSheet = true
                            },
                            onComplete: {
                                viewModel.completeTask(task)
                            }
                        )
                    }
                }
            }
            .padding(DesignTokens.Layout.horizontalPadding)
            .padding(.top, DesignTokens.Spacing.lg)
        }
        .gradientBackground()
        .navigationTitle(quadrant.title)
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                DiamondButton(icon: "chevron.left") {
                    dismiss()
                }
            }
            
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { showingArchive = true }) {
                    Text("Archive")
                        .font(.Theme.smallButtonLabel)
                        .foregroundStyle(Color.Accent.brandBlue)
                }
            }
        }
        .sheet(isPresented: $showingMoveSheet) {
            if let task = selectedTask {
                MoveTaskSheet(task: task, currentQuadrant: quadrant) { newQuadrant in
                    viewModel.moveTask(task, to: newQuadrant)
                    showingMoveSheet = false
                }
            }
        }
        .navigationDestination(isPresented: $showingArchive) {
            ArchiveView(quadrant: quadrant)
        }
        .onAppear {
            viewModel.taskManager = taskManager
        }
    }
}

#Preview {
    NavigationStack {
        TaskListView(quadrant: .urgentImportant)
            .environment(TaskManager())
    }
}

