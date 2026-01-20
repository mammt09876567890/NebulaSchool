//
//  ScadenzeSectionView.swift
//  NebulaSchool
//

import SwiftUI

struct ScadenzeSection: View {
    @EnvironmentObject var deadlinesManager: DeadlinesManager
    @Binding var showModal: Bool
    
    var body: some View {
        VStack(alignment: . leading, spacing: 16) {
            HStack {
                Text("Scadenze")
                    .font(.system(size: 18, weight:  .semibold))
                    .foregroundColor(.accentColor)
                
                Spacer()
                
                Button(action: { showModal = true }) {
                    Image(systemName:  "plus")
                        .font(.caption)
                        .foregroundColor(.accentColor)
                }
            }
            
            if deadlinesManager.deadlines. isEmpty {
                VStack(spacing: 8) {
                    Image(systemName: "calendar")
                        .font(.system(size: 24))
                        .opacity(0.3)
                    Text("Nessuna scadenza")
                        . font(.caption)
                        . opacity(0.6)
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .padding()
            } else {
                VStack(spacing: 8) {
                    ForEach(deadlinesManager.deadlines) { deadline in
                        DeadlineItemView(deadline: deadline)
                    }
                }
            }
            
            Spacer()
        }
        .padding(16)
        .background(
            Color.white.opacity(0.03)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.white. opacity(0.08), lineWidth: 1)
                )
        )
        .cornerRadius(20)
    }
}

struct DeadlineItemView: View {
    @EnvironmentObject var deadlinesManager: DeadlinesManager
    @State var deadline: Deadline
    
    var isUrgent: Bool {
        let days = Calendar.current.dateComponents([.day], from: Date(), to: deadline.dateObject).day ?? 0
        return days <= 3 && days >= 0
    }
    
    var relativeDate: String {
        let days = Calendar.current.dateComponents([.day], from: Date(), to: deadline.dateObject).day ?? 0
        
        switch days {
        case 0:
            return "Oggi"
        case 1:
            return "Domani"
        case -1:
            return "Ieri"
        case 2.. .:
            return "Tra \(days) giorni"
        default:
            return "\(abs(days)) giorni fa"
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 12) {
                Button(action: { deadline. completed. toggle() }) {
                    Image(systemName: deadline.completed ? "checkmark.square.fill" : "square")
                        .foregroundColor(. accentColor)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(deadline.title)
                        .font(.system(weight: .medium))
                        . strikethrough(deadline.completed)
                        .opacity(deadline.completed ? 0.6 : 1.0)
                    
                    HStack(spacing: 8) {
                        Text(relativeDate)
                            .font(.caption2)
                            .fontWeight(isUrgent ? .semibold : .regular)
                            .foregroundColor(isUrgent ? Color.red : . white)
                    }
                    .opacity(0.7)
                }
                
                Spacer()
                
                Button(action: { }) {
                    Image(systemName: "xmark")
                        .font(. caption)
                        .foregroundColor(.red)
                        . opacity(0.5)
                }
            }
            
            if ! deadline.description.isEmpty {
                Text(deadline.description)
                    .font(.caption)
                    .opacity(0.6)
                    .lineLimit(2)
            }
        }
        .padding(12)
        .background(isUrgent ? Color.red. opacity(0.05) : Color.white.opacity(0.02))
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(isUrgent ? Color.red. opacity(0.3) : Color.white.opacity(0.05), lineWidth: 1)
        )
        .cornerRadius(10)
    }
}

#Preview {
    ScadenzeSection(showModal: .constant(false))
        .environmentObject(DeadlinesManager())
}