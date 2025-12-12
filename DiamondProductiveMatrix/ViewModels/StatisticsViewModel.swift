import Foundation
import Observation

@Observable
class StatisticsViewModel {
    var taskManager: TaskManager
    var period: StatisticsPeriod = .week
    var selectedQuadrant: Quadrant?
    private let statisticsManager = StatisticsManager()
    private let tipsManager = TipsManager()
    
    init(taskManager: TaskManager) {
        self.taskManager = taskManager
    }
    
    var hasCompletedTasks: Bool {
        statistics().totalCompleted > 0
    }
    
    var currentTip: Tip? {
        tipsManager.getTip(for: statistics().totalCompleted)
    }
    
    func statistics() -> TaskStatistics {
        statisticsManager.calculateStatistics(from: taskManager.tasks, for: period)
    }
    
    func chartData() -> [DayData] {
        statisticsManager.filteredStatistics(
            from: taskManager.tasks,
            for: period,
            quadrant: selectedQuadrant
        )
    }
    
    func toggleQuadrant(_ quadrant: Quadrant) {
        if selectedQuadrant == quadrant {
            selectedQuadrant = nil
        } else {
            selectedQuadrant = quadrant
        }
    }
}


