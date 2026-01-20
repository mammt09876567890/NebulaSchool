//
//  OggiSectionView.swift
//  NebulaSchool
//

import SwiftUI

struct OggiSectionView: View {
    @EnvironmentObject var lessonsManager: LessonsManager
    @Binding var showModal: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Oggi")
                    .font(.system(size: 18, weight:  .semibold))
                    .foregroundColor(.accentColor)
                
                Spacer()
                
                Text("\(lessonsManager.lessons.count) lezioni")
                    .font(. caption)
                    .opacity(0.7)
            }
            
            if lessonsManager.lessons.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "star.fill")
                        .font(.system(size: 32))
                        .opacity(0.3)
                    Text("Nessuna lezione per oggi")
                        .opacity(0.6)
                    Text("Aggiungi la tua prima lezione!")
                        .font(.caption)
                        .opacity(0.4)
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .padding()
            } else {
                VStack(spacing: 12) {
                    ForEach(lessonsManager.lessons) { lesson in
                        LessonTimelineItemView(lesson: lesson)
                    }
                }
            }
            
            Button(action: { showModal = true }) {
                HStack(spacing: 8) {
                    Image(systemName: "plus")
                    Text("Aggiungi Lezione")
                }
                .frame(maxWidth: .infinity)
                .padding(12)
                .background(Color.accentColor.opacity(0.1))
                .cornerRadius(10)
                .foregroundColor(.accentColor)
            }
            
            Spacer()
        }
        .padding(16)
        .background(
            Color.white.opacity(0.03)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color. white.opacity(0.08), lineWidth: 1)
                )
        )
        .cornerRadius(20)
    }
}

struct LessonTimelineItemView: View {
    let lesson: Lesson
    @State private var isCurrent = false
    
    var body: some View {
        HStack(spacing: 12) {
            // Timeline dot
            Circle()
                .fill(Color.accentColor)
                .frame(width: 12, height: 12)
                .shadow(color: Color.accentColor.opacity(0.6), radius: 4)
                .scaleEffect(isCurrent ? 1.3 : 1.0)
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(lesson.subject)
                        .font(.system(weight: .semibold))
                        .foregroundColor(.accentColor)
                    
                    if isCurrent {
                        Text("IN CORSO")
                            .font(.caption2)
                            .fontWeight(.semibold)
                            .foregroundColor(.black)
                            .padding(. horizontal, 8)
                            .padding(.vertical, 2)
                            .background(Color.accentColor)
                            .cornerRadius(4)
                    }
                }
                
                Text(lesson.time)
                    .font(.caption)
                    .opacity(0.7)
                
                if ! lesson.room.isEmpty {
                    Text("Aula \(lesson.room)")
                        .font(.caption2)
                        .opacity(0.5)
                }
            }
            
            Spacer()
            
            Button(action: { }) {
                Image(systemName:  "xmark")
                    .font(. caption)
                    .foregroundColor(. red)
                    .opacity(0.5)
            }
        }
        .padding(12)
        .background(Color.white. opacity(0.02))
        .cornerRadius(10)
        .onAppear {
            checkIfCurrent()
        }
    }
    
    private func checkIfCurrent() {
        let components = lesson.time.split(separator: ":").map { String($0) }
        guard components.count == 2,
              let hour = Int(components[0]),
              let minute = Int(components[1]) else { return }
        
        let now = Date()
        let calendar = Calendar.current
        let currentHour = calendar.component(.hour, from: now)
        let currentMinute = calendar.component(. minute, from: now)
        let currentTimeInMinutes = currentHour * 60 + currentMinute
        let lessonTimeInMinutes = hour * 60 + minute
        
        isCurrent = abs(currentTimeInMinutes - lessonTimeInMinutes) < 30
    }
}

#Preview {
    OggiSectionView(showModal: . constant(false))
        .environmentObject(LessonsManager())
}