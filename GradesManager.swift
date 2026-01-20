//
//  GradesManager.swift
//  NebulaSchool
//

import SwiftUI

class GradesManager: ObservableObject {
    @Published var grades: [Grade] = []
    
    func addGrade(_ grade:  Grade) {
        grades.append(grade)
        grades.sort { $0.created > $1.created }
        NotificationManager.shared.show("Voto \(String(format: "%.1f", grade.value)) in \(grade.subject) aggiunto", type: .success)
    }
    
    func removeGrade(_ id: UUID) {
        grades.removeAll { $0.id == id }
        NotificationManager.shared. show("Voto rimosso", type: .info)
    }
    
    func calculateAverage() -> Double {
        guard !grades.isEmpty else { return 0 }
        let sum = grades.reduce(0) { $0 + $1.value }
        return sum / Double(grades.count)
    }
}