//
//  Models.swift
//  NebulaSchool
//

import Foundation

// MARK: - Lesson Model
struct Lesson: Identifiable, Codable {
    let id: UUID
    let subject: String
    let time: String
    let room: String
    let date: Date
    let created:  Date
    
    init(subject: String, time: String, room: String = "", date: Date = Date(), id: UUID = UUID()) {
        self.id = id
        self.subject = subject
        self. time = time
        self.room = room
        self.date = date
        self.created = Date()
    }
}

// MARK: - Grade Model
struct Grade: Identifiable, Codable {
    let id: UUID
    let subject: String
    let value: Double
    let type: String
    let date: String
    let created: Date
    
    init(subject: String, value: Double, type: String = "", date: Date = Date(), id: UUID = UUID()) {
        self.id = id
        self.subject = subject
        self. value = value
        self.type = type
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "it_IT")
        formatter.dateFormat = "dd/MM/yyyy"
        self.date = formatter.string(from: date)
        self.created = Date()
    }
}

// MARK: - Deadline Model
struct Deadline: Identifiable, Codable {
    let id: UUID
    let title: String
    let date: Date
    let description: String
    var completed: Bool
    let created: Date
    
    var dateObject: Date {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year, .month, .day], from: date)
        return calendar. date(from: components) ?? date
    }
    
    init(title: String, date: Date, description: String = "", completed: Bool = false, id: UUID = UUID()) {
        self.id = id
        self.title = title
        self. date = date
        self.description = description
        self.completed = completed
        self.created = Date()
    }
}

// MARK: - Notification Model
struct AppNotification: Identifiable {
    let id = UUID()
    let message: String
    let type: NotificationType
    let duration: TimeInterval
    
    var icon: String {
        switch type {
        case .success: 
            return "checkmark.circle.fill"
        case .error:
            return "xmark.circle.fill"
        case .info:
            return "info.circle.fill"
        }
    }
    
    var color: Color {
        switch type {
        case .success:
            return Color(red: 0, green:  1, blue: 0.53)
        case .error:
            return Color(red: 1, green: 0, blue:  0.43)
        case .info:
            return Color(red: 0, green: 0.85, blue: 1)
        }
    }
    
    var backgroundColor: Color {
        switch type {
        case .success:
            return Color(red: 0, green: 1, blue: 0.53).opacity(0.1)
        case .error:
            return Color(red: 1, green:  0, blue: 0.43).opacity(0.1)
        case .info:
            return Color(red: 0, green: 0.85, blue: 1).opacity(0.1)
        }
    }
}

enum NotificationType {
    case success, error, info
}

// MARK: - Theme Model
struct ThemeColors {
    let accent: Color
    let accentRGB: (Double, Double, Double)
    
    static let neonBlue = ThemeColors(
        accent: Color(red: 0, green:  0.85, blue: 1),
        accentRGB: (0, 0.85, 1)
    )
    
    static let cyberPink = ThemeColors(
        accent: Color(red:  1, green: 0, blue: 0.43),
        accentRGB: (1, 0, 0.43)
    )
    
    static let emeraldGreen = ThemeColors(
        accent: Color(red: 0, green: 1, blue: 0.53),
        accentRGB: (0, 1, 0.53)
    )
    
    static let amberGold = ThemeColors(
        accent: Color(red: 1, green: 0.72, blue: 0),
        accentRGB: (1, 0.72, 0)
    )
    
    static let cosmicPurple = ThemeColors(
        accent: Color(red: 0.55, green: 0.35, blue: 0.96),
        accentRGB: (0.55, 0.35, 0.96)
    )
}