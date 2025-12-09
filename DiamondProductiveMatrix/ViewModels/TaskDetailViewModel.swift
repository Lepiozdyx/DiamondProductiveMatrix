import Foundation
import Observation

@Observable
class TaskDetailViewModel {
    var taskManager: TaskManager
    var quadrant: Quadrant
    var showingArchive = false
    var showingMoveSheet = false
    var selectedTask: Task?
    
    init(taskManager: TaskManager, quadrant: Quadrant) {
        self.taskManager = taskManager
        self.quadrant = quadrant
    }
    
    func tasks() -> [Task] {
        taskManager.tasks(for: quadrant)
    }
    
    func completedTasks() -> [Task] {
        taskManager.completedTasks(for: quadrant)
    }
    
    func moveTask(_ task: Task, to quadrant: Quadrant) {
        taskManager.moveTask(task, to: quadrant)
    }
    
    func completeTask(_ task: Task) {
        taskManager.completeTask(task)
    }
}

