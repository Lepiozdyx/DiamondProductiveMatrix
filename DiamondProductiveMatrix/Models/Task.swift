import Foundation

struct Task: Identifiable, Codable {
    let id: UUID
    var title: String
    var quadrant: Quadrant
    let createdAt: Date
    var completedAt: Date?
    var isCompleted: Bool
    
    init(id: UUID = UUID(), title: String, quadrant: Quadrant, createdAt: Date = Date(), completedAt: Date? = nil, isCompleted: Bool = false) {
        self.id = id
        self.title = title
        self.quadrant = quadrant
        self.createdAt = createdAt
        self.completedAt = completedAt
        self.isCompleted = isCompleted
    }
}


