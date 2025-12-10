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
                    innerRadius: .ratio(0.5),
                    outerRadius: .ratio(1),
                    angularInset: 2
                )
                .foregroundStyle(item.quadrant.colors.border)
                .opacity(selectedQuadrant == nil || selectedQuadrant == item.quadrant ? 1.0 : 0.2)
                .annotation(position: .overlay) {
                    if item.count > 0 {
                        Image("\(item.quadrant.icon)")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 20)
                    }
                }
            }
            .chartBackground { _ in
                VStack(spacing: 4) {
                    if let selected = selectedQuadrant,
                       let count = statistics.byQuadrant[selected] {
                        Text("\(count)")
                            .font(Font.Theme.sectionSubtitle)
                            .foregroundStyle(selected.colors.baseHighlight)
                    } else {
                        Text("\(statistics.totalCompleted)")
                            .font(Font.Theme.sectionSubtitle)
                            .foregroundStyle(Color.Text.primary)
                        
                        Text("Total")
                            .font(.Theme.caption)
                            .foregroundStyle(Color.Text.secondary)
                    }
                }
            }
            .frame(height: 200)
            
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: DesignTokens.Spacing.md) {
                ForEach(Quadrant.allCases) { quadrant in
                    Button(action: { onQuadrantTap(quadrant) }) {
                        HStack(spacing: DesignTokens.Spacing.sm) {
                            Image(quadrant.icon)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 25)
                                .foregroundStyle(quadrant.colors.border)
                            
                            Text(quadrant.title)
                                .font(.Theme.pillLabel)
                                .foregroundStyle(Color.Text.secondary)
                            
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
}

