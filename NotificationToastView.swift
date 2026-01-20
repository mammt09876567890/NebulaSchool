//
//  NotificationToastView.swift
//  NebulaSchool
//

import SwiftUI

struct NotificationToastView:  View {
    @EnvironmentObject var notificationManager: NotificationManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ForEach(notificationManager.notifications) { notification in
                HStack(spacing: 12) {
                    Image(systemName: notification.icon)
                        .foregroundColor(notification.color)
                    
                    Text(notification.message)
                        .font(.caption)
                    
                    Spacer()
                    
                    Button(action: { notificationManager. hide(notification. id) }) {
                        Image(systemName: "xmark")
                            .font(.caption)
                            .opacity(0.5)
                    }
                }
                .padding(12)
                .background(notification.backgroundColor)
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(notification.color.opacity(0.3), lineWidth: 1)
                )
            }
            
            Spacer()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    NotificationToastView()
        .environmentObject(NotificationManager())
}