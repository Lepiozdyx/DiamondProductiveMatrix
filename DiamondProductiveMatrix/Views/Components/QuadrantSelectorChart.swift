import SwiftUI

struct QuadrantSelectorChart: View {
    let selectedQuadrant: Quadrant?
    let onQuadrantTap: (Quadrant) -> Void
    
    private let size: CGFloat = 280
    private let innerRadius: CGFloat = 90
    
    var body: some View {
        ZStack {
            ForEach(Array(Quadrant.allCases.enumerated()), id: \.element.id) { index, quadrant in
                QuadrantSegment(
                    quadrant: quadrant,
                    startAngle: startAngle(for: index),
                    endAngle: endAngle(for: index),
                    innerRadius: innerRadius,
                    outerRadius: size / 2,
                    isSelected: selectedQuadrant == quadrant
                )
                .onTapGesture {
                    onQuadrantTap(quadrant)
                }
            }
            
            Circle()
                .fill(Color.Background.card)
                .frame(width: innerRadius * 2, height: innerRadius * 2)
            
            VStack(spacing: DesignTokens.Spacing.xs) {
                Text("Task execution")
                    .font(.Theme.caption)
                    .foregroundStyle(Color.Text.muted)
                
                Text("diagram")
                    .font(.Theme.caption)
                    .foregroundStyle(Color.Text.muted)
            }
        }
        .frame(width: size, height: size)
    }
    
    private func startAngle(for index: Int) -> Angle {
        Angle(degrees: Double(index) * 90 - 90)
    }
    
    private func endAngle(for index: Int) -> Angle {
        Angle(degrees: Double(index + 1) * 90 - 90)
    }
}

struct QuadrantSegment: View {
    let quadrant: Quadrant
    let startAngle: Angle
    let endAngle: Angle
    let innerRadius: CGFloat
    let outerRadius: CGFloat
    let isSelected: Bool
    
    private let strokeWidth: CGFloat = 3
    
    var body: some View {
        ZStack {
            DonutSegmentShape(
                startAngle: startAngle,
                endAngle: endAngle,
                innerRadius: innerRadius,
                outerRadius: outerRadius
            )
            .fill(quadrant.colors.base)
            .opacity(isSelected ? 1.0 : 0.6)
            
            DonutSegmentShape(
                startAngle: startAngle,
                endAngle: endAngle,
                innerRadius: innerRadius,
                outerRadius: outerRadius
            )
            .stroke(
                isSelected ? quadrant.colors.baseHighlight : Color.clear,
                lineWidth: strokeWidth
            )
            
            let midAngle = (startAngle.degrees + endAngle.degrees) / 2
            let labelRadius = (innerRadius + outerRadius) / 2
            let labelX = CGFloat(cos(midAngle * .pi / 180)) * labelRadius
            let labelY = CGFloat(sin(midAngle * .pi / 180)) * labelRadius
            
            VStack(spacing: 4) {
                Image(quadrant.icon)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 20)
                
                Text(quadrant.title)
                    .font(Font.Theme.pillLabel)
                    .foregroundStyle(Color.Text.primary)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .frame(width: 60)
            }
            .offset(x: labelX, y: labelY)
        }
    }
}

struct DonutSegmentShape: Shape {
    let startAngle: Angle
    let endAngle: Angle
    let innerRadius: CGFloat
    let outerRadius: CGFloat
    
    func path(in rect: CGRect) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        var path = Path()
        
        let adjustedStart = startAngle - .degrees(90)
        let adjustedEnd = endAngle - .degrees(90)
        
        let outerStartPoint = CGPoint(
            x: center.x + outerRadius * CGFloat(cos(adjustedStart.radians)),
            y: center.y + outerRadius * CGFloat(sin(adjustedStart.radians))
        )
        path.move(to: outerStartPoint)
        
        path.addArc(
            center: center,
            radius: outerRadius,
            startAngle: adjustedStart,
            endAngle: adjustedEnd,
            clockwise: false
        )
        
        let innerEndPoint = CGPoint(
            x: center.x + innerRadius * CGFloat(cos(adjustedEnd.radians)),
            y: center.y + innerRadius * CGFloat(sin(adjustedEnd.radians))
        )
        path.addLine(to: innerEndPoint)
        
        path.addArc(
            center: center,
            radius: innerRadius,
            startAngle: adjustedEnd,
            endAngle: adjustedStart,
            clockwise: true
        )
        
        path.closeSubpath()
        
        return path
    }
}

#Preview {
    QuadrantSelectorChart(
        selectedQuadrant: .urgentImportant,
        onQuadrantTap: { _ in }
    )
}
