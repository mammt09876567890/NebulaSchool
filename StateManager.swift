//
//  StateManager.swift
//  NebulaSchool
//

import SwiftUI

class StateManager: ObservableObject {
    @Published var currentTheme: String = "neon-blue"
    @Published var lessons: [Lesson] = []
    @Published var grades: [Grade] = []
    @Published var deadlines: [Deadline] = []
    
    private let storageKey = "nebula_school_data"
    private let autoSaveInterval:  TimeInterval = 30
    
    init() {
        startAutoSave()
    }
    
    func loadFromStorage() {
        if let data = UserDefaults.standard.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode(StorageData.self, from: data) {
            DispatchQueue.main.async {
                self.currentTheme = decoded.currentTheme
                self.lessons = decoded.lessons
                self.grades = decoded.grades
                self. deadlines = decoded.deadlines
            }
        }
    }
    
    func saveToStorage() {
        let data = StorageData(
            currentTheme: currentTheme,
            lessons: lessons,
            grades: grades,
            deadlines: deadlines
        )
        
        if let encoded = try? JSONEncoder().encode(data) {
            UserDefaults.standard.set(encoded, forKey: storageKey)
        }
    }
    
    private func startAutoSave() {
        Timer.scheduledTimer(withTimeInterval: autoSaveInterval, repeats: true) { _ in
            self.saveToStorage()
        }
    }
}

struct StorageData: Codable {
    let currentTheme: String
    let lessons: [Lesson]
    let grades:  [Grade]
    let deadlines: [Deadline]
}