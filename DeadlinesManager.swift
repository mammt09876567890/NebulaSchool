//
//  DeadlinesManager.swift
//  NebulaSchool
//

import SwiftUI

class DeadlinesManager: ObservableObject {
    @Published var deadlines: [Deadline] = []
    
    func addDeadline(_ deadline: Deadline) {
        deadlines.append(deadline)
        deadlines.sort { $0.date < $1.date }
        NotificationManager.shared.show("Scadenza \"\(deadline.title)\" aggiunta", type: .success)
    }
    
    func removeDeadline(_ id: UUID) {
        deadlines.removeAll { $0.id == id }
        NotificationManager.shared. show("Scadenza rimossa", type: .info)
    }
    
    func toggleDeadline(_ id: UUID) {
        if let index = deadlines.firstIndex(where: { $0.id == id }) {
            deadlines[index].completed. toggle()
            let status = deadlines[index].completed ?  "completata" : "ripristinata"
            NotificationManager.shared.show("Scadenza \(status)", type: .info)
        }
    }
}