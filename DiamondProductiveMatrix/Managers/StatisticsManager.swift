import Foundation

class StatisticsManager {
    func calculateStatistics(from tasks: [Task], for period: StatisticsPeriod) -> TaskStatistics {
        let completedTasks = tasks.filter { $0.isCompleted }
        
        let byQuadrant = Dictionary(grouping: completedTasks, by: { $0.quadrant })
            .mapValues { $0.count }
        
        let allQuadrants = Quadrant.allCases
        let quadrantCounts = allQuadrants.reduce(into: [Quadrant: Int]()) { result, quadrant in
            result[quadrant] = byQuadrant[quadrant] ?? 0
        }
        
        let (weeklyData, monthlyData) = calculateTimeSeriesData(from: completedTasks)
        
        return TaskStatistics(
            totalCompleted: completedTasks.count,
            byQuadrant: quadrantCounts,
            weeklyData: weeklyData,
            monthlyData: monthlyData
        )
    }
    
    func filteredStatistics(from tasks: [Task], for period: StatisticsPeriod, quadrant: Quadrant?) -> [DayData] {
        let completedTasks = tasks.filter { $0.isCompleted }
        let filteredTasks = quadrant != nil ? completedTasks.filter { $0.quadrant == quadrant } : completedTasks
        
        let (weeklyData, monthlyData) = calculateTimeSeriesData(from: filteredTasks)
        return period == .week ? weeklyData : monthlyData
    }
    
    private func calculateTimeSeriesData(from tasks: [Task]) -> ([DayData], [DayData]) {
        let now = Date()
        let weekStart = now.startOfWeek()
        let monthStart = now.startOfMonth()
        
        let weeklyTasks = tasks.filter {
            guard let completedAt = $0.completedAt else { return false }
            return completedAt >= weekStart && completedAt <= now
        }
        
        let monthlyTasks = tasks.filter {
            guard let completedAt = $0.completedAt else { return false }
            return completedAt >= monthStart && completedAt <= now
        }
        
        let weeklyData = generateDayData(for: weeklyTasks, from: weekStart, days: 7)
        let monthlyData = generateDayData(for: monthlyTasks, from: monthStart, days: daysInCurrentMonth())
        
        return (weeklyData, monthlyData)
    }
    
    private func generateDayData(for tasks: [Task], from startDate: Date, days: Int) -> [DayData] {
        var dayDataArray: [DayData] = []
        let calendar = Calendar.current
        
        for dayOffset in 0..<days {
            guard let date = calendar.date(byAdding: .day, value: dayOffset, to: startDate) else { continue }
            let dayStart = date.startOfDay()
            let dayEnd = calendar.date(byAdding: .day, value: 1, to: dayStart) ?? dayStart
            
            let count = tasks.filter {
                guard let completedAt = $0.completedAt else { return false }
                return completedAt >= dayStart && completedAt < dayEnd
            }.count
            
            dayDataArray.append(DayData(date: dayStart, count: count))
        }
        
        return dayDataArray
    }
    
    private func daysInCurrentMonth() -> Int {
        let calendar = Calendar.current
        let now = Date()
        let range = calendar.range(of: .day, in: .month, for: now)
        return range?.count ?? 30
    }
}


