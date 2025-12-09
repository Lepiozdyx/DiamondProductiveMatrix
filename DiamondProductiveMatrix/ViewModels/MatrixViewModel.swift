import Foundation
import Observation

@Observable
class MatrixViewModel {
    var taskManager: TaskManager
    var showingNewTask = false
    
    init(taskManager: TaskManager) {
        self.taskManager = taskManager
    }
    
    func recentTasks(for quadrant: Quadrant) -> [Task] {
        taskManager.recentTasks(for: quadrant, limit: 3)
    }
    
    func taskCount(for quadrant: Quadrant) -> Int {
        taskManager.tasks(for: quadrant).count
    }
}


