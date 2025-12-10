import SwiftUI

struct TaskPillView: View {
    let task: Task
    
    var body: some View {
        HStack {
            Circle()
                .scaledToFit()
                .frame(height: 5)
                .foregroundStyle(Color.Text.onAccent)
            
            Text(task.title)
                .font(.Theme.pillLabel)
                .foregroundStyle(Color.Text.onAccent)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 10)
        .padding(.horizontal, 14)
        .background(task.quadrant.colors.pill)
        .cornerRadius(12)
    }
}

#Preview {
    VStack(spacing: 8) {
        TaskPillView(task: Task(title: "Complete project", quadrant: .urgentImportant))
        TaskPillView(task: Task(title: "Review code", quadrant: .notUrgentImportant))
        TaskPillView(task: Task(title: "Team meeting", quadrant: .urgentNotImportant))
        TaskPillView(task: Task(title: "Check emails", quadrant: .notUrgentNotImportant))
    }
    .padding()
    .gradientBackground()
}

