import SwiftUI

struct StatisticsView: View {
    @Environment(TaskManager.self) private var taskManager
    @State private var viewModel: StatisticsViewModel
    
    init(taskManager: TaskManager) {
        _viewModel = State(initialValue: StatisticsViewModel(taskManager: taskManager))
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: DesignTokens.Spacing.xl) {
                    VStack(alignment: .leading, spacing: DesignTokens.Spacing.sm) {
                        Text("STATISTICS")
                            .font(.Theme.screenTitle)
                            .foregroundStyle(Color.Accent.brandYellow)
                            .textCase(.uppercase)
                        
                        Text("Track your productivity progress")
                            .font(.Theme.body)
                            .foregroundStyle(Color.Text.secondary)
                    }
                    
                    SegmentControl(selectedPeriod: $viewModel.period)
                    
                    if viewModel.hasCompletedTasks, let tip = viewModel.currentTip {
                        TipOfTheDayView(tip: tip)
                    }
                    
                    VStack(alignment: .leading, spacing: DesignTokens.Spacing.md) {
                        Text("Completed Tasks")
                            .font(.Theme.sectionSubtitle)
                            .foregroundStyle(Color.Text.primary)
                        
                        DonutChartView(
                            statistics: viewModel.statistics(),
                            selectedQuadrant: viewModel.selectedQuadrant,
                            onQuadrantTap: { quadrant in
                                viewModel.toggleQuadrant(quadrant)
                            }
                        )
                    }
                    
                    VStack(alignment: .leading, spacing: DesignTokens.Spacing.md) {
                        Text("Execution Schedule")
                            .font(.Theme.sectionSubtitle)
                            .foregroundStyle(Color.Text.primary)
                        
                        LineChartView(
                            data: viewModel.chartData(),
                            period: viewModel.period
                        )
                    }
                }
                .padding(DesignTokens.Layout.horizontalPadding)
            }
            .scrollIndicators(.hidden)
            .gradientBackground()
        }
        .onAppear {
            viewModel.taskManager = taskManager
        }
    }
}

#Preview {
    StatisticsView(taskManager: TaskManager())
        .environment(TaskManager())
}

