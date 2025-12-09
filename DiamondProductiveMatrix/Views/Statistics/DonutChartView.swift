import SwiftUI
import Charts

struct DonutChartView: View {
    let statistics: TaskStatistics
    let selectedQuadrant: Quadrant?
    let onQuadrantTap: (Quadrant) -> Void
    
    var chartData: [(quadrant: Quadrant, count: Int)] {
        Quadrant.allCases.map { quadrant in
            (quadrant, statistics.byQuadrant[quadrant] ?? 0)
        }
    }
    
    var body: some View {
        VStack(spacing: DesignTokens.Spacing.lg) {
            Chart(chartData, id: \.quadrant) { item in
                SectorMark(
                    angle: .value("Count", item.count),
                    innerRadius: .ratio(0.45),
                    outerRadius: .ratio(0.9),
                    angularInset: 2
                )
                .foregroundStyle(item.quadrant.colors.border)
                .opacity(selectedQuadrant == nil || selectedQuadrant == item.quadrant ? 1.0 : 0.3)
            }
            .frame(height: 200)
            .chartBackground { _ in
                Circle()
                    .fill(Color.Background.card)
                    .frame(width: 90, height: 90)
            }
            
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: DesignTokens.Spacing.md) {
                ForEach(Quadrant.allCases) { quadrant in
                    Button(action: { onQuadrantTap(quadrant) }) {
                        HStack(spacing: DesignTokens.Spacing.sm) {
                            Circle()
                                .fill(quadrant.colors.border)
                                .frame(width: 12, height: 12)
                            
                            VStack(alignment: .leading, spacing: 2) {
                                Text(quadrant.subtitle)
                                    .font(.Theme.caption)
                                    .foregroundStyle(Color.Text.secondary)
                                    .lineLimit(1)
                                
                                Text("\(statistics.byQuadrant[quadrant] ?? 0)")
                                    .font(.Theme.pillLabel)
                                    .foregroundStyle(Color.Text.primary)
                            }
                            
                            Spacer()
                        }
                        .padding(DesignTokens.Spacing.sm)
                        .background(Color.Background.card)
                        .cornerRadius(DesignTokens.CornerRadius.sm)
                        .overlay(
                            RoundedRectangle(cornerRadius: DesignTokens.CornerRadius.sm)
                                .stroke(
                                    selectedQuadrant == quadrant ? Color.Accent.brandBlue : Color.clear,
                                    lineWidth: 2
                                )
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

#Preview {
    let stats = TaskStatistics(
        totalCompleted: 42,
        byQuadrant: [
            .urgentImportant: 12,
            .notUrgentImportant: 18,
            .urgentNotImportant: 8,
            .notUrgentNotImportant: 4
        ],
        weeklyData: [],
        monthlyData: []
    )
    
    return DonutChartView(
        statistics: stats,
        selectedQuadrant: nil,
        onQuadrantTap: { _ in }
    )
    .padding()
    .gradientBackground()
}

