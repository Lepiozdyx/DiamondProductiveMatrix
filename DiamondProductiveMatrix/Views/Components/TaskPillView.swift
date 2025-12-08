import SwiftUI

struct TaskPillView: View {
    let task: Task
    
    var body: some View {
        Text(task.title)
            .font(.Theme.pillLabel)
            .foregroundStyle(Color.Text.onAccent)
            .lineLimit(1)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.vertical, 10)
            .padding(.horizontal, 14)
            .background(task.quadrant.colors.pill)
            .cornerRadius(12)
    }
}

#Preview {
    TaskPillView(task: Task.init(title: "Task", quadrant: .urgentNotImportant))
        .padding()
}
