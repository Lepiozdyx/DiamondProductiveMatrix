import Foundation
import Observation

@Observable
class TaskManager {
    var tasks: [Task] = []
    
    private let tasksKey = "savedTasks"
    
    init() {
        loadTasks()
    }
    
    func addTask(title: String, quadrant: Quadrant) {
        let task = Task(title: title, quadrant: quadrant)
        tasks.append(task)
        saveTasks()
    }
    
    func updateTask(_ task: Task) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index] = task
            saveTasks()
        }
    }
    
    func deleteTask(_ task: Task) {
        tasks.removeAll { $0.id == task.id }
        saveTasks()
    }
    
    func moveTask(_ task: Task, to quadrant: Quadrant) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index].quadrant = quadrant
            saveTasks()
        }
    }
    
    func completeTask(_ task: Task) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index].isCompleted = true
            tasks[index].completedAt = Date()
            saveTasks()
        }
    }
    
    func tasks(for quadrant: Quadrant) -> [Task] {
        tasks.filter { $0.quadrant == quadrant && !$0.isCompleted }
            .sorted { $0.createdAt > $1.createdAt }
    }
    
    func completedTasks(for quadrant: Quadrant) -> [Task] {
        tasks.filter { $0.quadrant == quadrant && $0.isCompleted }
            .sorted { ($0.completedAt ?? $0.createdAt) > ($1.completedAt ?? $1.createdAt) }
    }
    
    func recentTasks(for quadrant: Quadrant, limit: Int = 3) -> [Task] {
        Array(tasks(for: quadrant).prefix(limit))
    }
    
    private func saveTasks() {
        if let encoded = try? JSONEncoder().encode(tasks) {
            UserDefaults.standard.set(encoded, forKey: tasksKey)
        }
    }
    
    private func loadTasks() {
        if let data = UserDefaults.standard.data(forKey: tasksKey),
           let decoded = try? JSONDecoder().decode([Task].self, from: data) {
            tasks = decoded
        }
    }
}


