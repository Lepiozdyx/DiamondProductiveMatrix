import SwiftUI

struct MainTabView: View {
    @Environment(TaskManager.self) private var taskManager
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            MatrixView(taskManager: taskManager)
                .tabItem {
                    VStack {
                        Image(.listIcon)
                            .resizable()
                            .renderingMode(.template)

                        Text("Matrix")
                            .font(.Theme.tabBarLabel)
                    }
                }
                .tag(0)
            
            StatisticsView(taskManager: taskManager)
                .tabItem {
                    VStack {
                        Image(.chartIcon)
                            .resizable()
                            .renderingMode(.template)
                        
                        Text("Statistics")
                            .font(.Theme.tabBarLabel)
                    }
                }
                .tag(1)
        }
        .tint(Color.Accent.brandBlue)
    }
}

#Preview {
    MainTabView()
        .environment(TaskManager())
}
