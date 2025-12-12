import SwiftUI

struct MatrixView: View {
    @Environment(TaskManager.self) private var taskManager
    @State private var viewModel: MatrixViewModel
    @State private var selectedQuadrant: Quadrant?
    
    init(taskManager: TaskManager) {
        _viewModel = State(initialValue: MatrixViewModel(taskManager: taskManager))
    }
    
    let columns = [
        GridItem(.flexible(), spacing: DesignTokens.Grid.columnSpacing),
        GridItem(.flexible(), spacing: DesignTokens.Grid.columnSpacing)
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                ZStack {
                    VStack(alignment: .leading, spacing: DesignTokens.Spacing.xl) {
                        VStack(alignment: .leading, spacing: DesignTokens.Spacing.sm) {
                            Text("MATRIX")
                                .font(.Theme.screenTitle)
                                .foregroundStyle(Color.Accent.brandYellow)
                                .textCase(.uppercase)
                            
                            Text("Manage tasks by urgency and importance")
                                .font(.Theme.body)
                                .foregroundStyle(Color.Text.secondary)
                        }
                        
                        ZStack {
                            LazyVGrid(columns: columns, spacing: DesignTokens.Grid.rowSpacing) {
                                ForEach(Quadrant.allCases) { quadrant in
                                    QuadrantCardView(
                                        quadrant: quadrant,
                                        tasks: viewModel.recentTasks(for: quadrant),
                                        onTap: {
                                            selectedQuadrant = quadrant
                                        }
                                    )
                                    .frame(minHeight: 250)
                                }
                            }
                            
                            FloatingAddButton {
                                viewModel.showingNewTask = true
                            }
                        }
                        .padding(.top)
                    }
                    .padding(DesignTokens.Layout.horizontalPadding)
                }
            }
            .scrollIndicators(.hidden)
            .gradientBackground()
            .sheet(isPresented: $viewModel.showingNewTask) {
                NewTaskSheet()
            }
            .navigationDestination(item: $selectedQuadrant) { quadrant in
                TaskListView(quadrant: quadrant)
            }
        }
    }
}

#Preview {
    MatrixView(taskManager: TaskManager())
        .environment(TaskManager())
}

