//
//  ThemeManager.swift
//  NebulaSchool
//

import SwiftUI

class ThemeManager: ObservableObject {
    @Published var currentTheme: String = "neon-blue"
    @Published var accentColor: Color = Color(red: 0, green: 0.85, blue: 1)
    
    private let stateManager = StateManager()
    
    let themes: [String: ThemeColors] = [
        "Neon Blue": . neonBlue,
        "Cyber Pink": .cyberPink,
        "Emerald Green": .emeraldGreen,
        "Amber Gold": . amberGold,
        "Cosmic Purple": .cosmicPurple
    ]
    
    func loadTheme(_ themeName: String) {
        currentTheme = themeName
        
        if let theme = themes[themeName] {
            accentColor = theme.accent
        }
    }
    
    func applyTheme(_ themeName: String) {
        withAnimation(.easeInOut(duration: 0.3)) {
            loadTheme(themeName)
        }
        stateManager.updateState(\. currentTheme, value: themeName)
    }
}

extension StateManager {
    func updateState<T>(_ keyPath: WritableKeyPath<StateManager, T>, value: T) {
        self[keyPath:  keyPath] = value
        saveToStorage()
    }
}