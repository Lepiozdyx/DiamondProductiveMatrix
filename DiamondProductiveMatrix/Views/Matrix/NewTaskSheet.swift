import SwiftUI

struct NewTaskSheet: View {
    @Environment(TaskManager.self) private var taskManager
    @Environment(\.dismiss) private var dismiss
    @FocusState private var isTextEditorFocused: Bool
    
    @State private var taskTitle = ""
    @State private var selectedQuadrant: Quadrant?
    
    private var isSaveEnabled: Bool {
        !taskTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && selectedQuadrant != nil
    }
    
    var body: some View {
        ZStack {
            Color.Background.root
                .ignoresSafeArea()
                .onTapGesture {
                    isTextEditorFocused = false
                }
            
            VStack(alignment: .leading, spacing: DesignTokens.Spacing.xl) {
                HStack {
                    DiamondButton(icon: "arrow.left") {
                        dismiss()
                    }
                    
                    Spacer()
                    
                    Text("NEW TASK")
                        .font(.Theme.modalScreenTitle)
                        .foregroundStyle(Color.Text.primary)
                }
                
                VStack(alignment: .leading, spacing: DesignTokens.Spacing.md) {
                    Text("What needs to be done?")
                        .font(.Theme.sectionSubtitle)
                        .foregroundStyle(Color.Text.secondary)
                    
                    TextEditor(text: $taskTitle)
                        .font(.Theme.body)
                        .foregroundStyle(Color.Text.primary)
                        .scrollContentBackground(.hidden)
                        .background(Color.Background.input)
                        .cornerRadius(DesignTokens.CornerRadius.sm)
                        .frame(height: 100)
                        .focused($isTextEditorFocused)
                }
                
                VStack(alignment: .leading, spacing: DesignTokens.Spacing.md) {
                    Text("Select Priority")
                        .font(.Theme.sectionSubtitle)
                        .foregroundStyle(Color.Text.secondary)
                    
                    QuadrantSelector(selectedQuadrant: $selectedQuadrant)
                }
                .padding(.bottom, 20)
                
                Button(action: saveTask) {
                    Text("Save")
                        .font(.Theme.primaryButtonLabel)
                        .foregroundStyle(Color.Text.onAccent)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(
                            Rectangle()
                                .fill(Color.Accent.brandBlueDark)
                                .cornerRadius(DesignTokens.CornerRadius.xs)
                                .overlay {
                                    Rectangle()
                                        .fill(Color.Accent.brandBlue)
                                        .cornerRadius(DesignTokens.CornerRadius.xs)
                                        .padding(6)
                                }
                        )
                        .cornerRadius(DesignTokens.CornerRadius.md)
                        .cardShadow()
                }
                .disabled(!isSaveEnabled)
                .buttonStyle(.plain)
                
                Spacer()
            }
            .padding(DesignTokens.Layout.horizontalPadding)
            .padding(.top, DesignTokens.Layout.verticalPaddingTop)
        }
        .gradientBackground()
    }
    
    private func saveTask() {
        guard let quadrant = selectedQuadrant else { return }
        let trimmedTitle = taskTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedTitle.isEmpty else { return }
        
        taskManager.addTask(title: trimmedTitle, quadrant: quadrant)
        dismiss()
    }
}

#Preview {
    NewTaskSheet()
        .environment(TaskManager())
}

