//
//  NebulaSchoolApp.swift
//  NebulaSchool
//

import SwiftUI

@main
struct NebulaSchoolApp: App {
    @StateObject private var appCoordinator = AppCoordinator()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appCoordinator. stateManager)
                .environmentObject(appCoordinator.themeManager)
                .environmentObject(appCoordinator.lessonsManager)
                .environmentObject(appCoordinator.gradesManager)
                .environmentObject(appCoordinator.deadlinesManager)
                .preferredColorScheme(.dark)
        }
    }
}

// MARK: - App Coordinator
class AppCoordinator: ObservableObject {
    @Published var stateManager = StateManager()
    @Published var themeManager = ThemeManager()
    @Published var lessonsManager = LessonsManager()
    @Published var gradesManager = GradesManager()
    @Published var deadlinesManager = DeadlinesManager()
    
    init() {
        stateManager.loadFromStorage()
        themeManager.loadTheme(stateManager.currentTheme)
    }
}