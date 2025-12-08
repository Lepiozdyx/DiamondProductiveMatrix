//
//  DiamondProductiveMatrixApp.swift
//  DiamondProductiveMatrix
//
//  Created by Alex on 08.12.2025.
//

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
