import SwiftUI
import Charts

struct LineChartView: View {
    let data: [DayData]
    let period: StatisticsPeriod
    
    var body: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.md) {
            Text("Execution Schedule")
                .font(.Theme.sectionSubtitle)
                .foregroundStyle(Color.Text.primary)
            
            if data.allSatisfy({ $0.count == 0 }) {
                VStack(spacing: DesignTokens.Spacing.md) {
                    Image(systemName: "chart.line.uptrend.xyaxis")
                        .font(.system(size: 32))
                        .foregroundStyle(Color.Text.muted)
                    
                    Text("No completed tasks in this period")
                        .font(.Theme.body)
                        .foregroundStyle(Color.Text.muted)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 200)
            } else {
                Chart(data) { item in
                    LineMark(
                        x: .value("Date", item.date),
                        y: .value("Count", item.count)
                    )
                    .foregroundStyle(Color.Accent.brandBlue)
                    .lineStyle(StrokeStyle(lineWidth: 2))
                    
                    PointMark(
                        x: .value("Date", item.date),
                        y: .value("Count", item.count)
                    )
                    .foregroundStyle(Color.Accent.brandBlue)
                    .symbolSize(30)
                }
                .frame(height: 200)
                .chartXAxis {
                    AxisMarks(values: .automatic) { value in
                        if let date = value.as(Date.self) {
                            AxisValueLabel {
                                Text(axisLabel(for: date))
                                    .font(.Theme.caption)
                                    .foregroundStyle(Color.Text.muted)
                            }
                        }
                    }
                }
                .chartYAxis {
                    AxisMarks { value in
                        AxisGridLine()
                            .foregroundStyle(Color.State.divider)
                        AxisValueLabel {
                            if let count = value.as(Int.self) {
                                Text("\(count)")
                                    .font(.Theme.caption)
                                    .foregroundStyle(Color.Text.muted)
                            }
                        }
                    }
                }
            }
        }
        .padding(DesignTokens.Spacing.lg)
        .background(Color.Background.card)
        .cornerRadius(DesignTokens.CornerRadius.lg)
    }
    
    private func axisLabel(for date: Date) -> String {
        switch period {
        case .week:
            return DateFormatter.dayNameFormatter.string(from: date)
        case .month:
            return DateFormatter.monthDayFormatter.string(from: date)
        }
    }
}

#Preview("With Data") {
    let calendar = Calendar.current
    let today = Date()
    let data = (0..<7).map { day in
        DayData(
            date: calendar.date(byAdding: .day, value: day, to: today.startOfWeek()) ?? today,
            count: Int.random(in: 0...10)
        )
    }
    
    return LineChartView(data: data, period: .week)
        .padding()
        .gradientBackground()
}

#Preview("Empty Data") {
    let calendar = Calendar.current
    let today = Date()
    let data = (0..<7).map { day in
        DayData(
            date: calendar.date(byAdding: .day, value: day, to: today.startOfWeek()) ?? today,
            count: 0
        )
    }
    
    return LineChartView(data: data, period: .week)
        .padding()
        .gradientBackground()
}

