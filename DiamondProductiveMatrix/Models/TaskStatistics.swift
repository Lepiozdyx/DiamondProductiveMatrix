import Foundation

struct TaskStatistics {
    let totalCompleted: Int
    let byQuadrant: [Quadrant: Int]
    let weeklyData: [DayData]
    let monthlyData: [DayData]
}

struct DayData: Identifiable {
    let id: UUID
    let date: Date
    let count: Int
    
    init(id: UUID = UUID(), date: Date, count: Int) {
        self.id = id
        self.date = date
        self.count = count
    }
}

enum StatisticsPeriod {
    case week
    case month
}


