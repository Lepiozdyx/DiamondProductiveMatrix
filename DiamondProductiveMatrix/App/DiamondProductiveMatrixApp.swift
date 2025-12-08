import SwiftUI

@main
struct DiamondProductiveMatrixApp: App {
    @State private var taskManager = TaskManager()
    
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environment(taskManager)
                .preferredColorScheme(.dark)
        }
    }
}
