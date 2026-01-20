//
//  AddLessonModalView.swift
//  NebulaSchool
//

import SwiftUI

struct AddLessonModalView: View {
    @EnvironmentObject var lessonsManager: LessonsManager
    @Binding var isPresented: Bool
    
    @State private var subject = ""
    @State private var time = Date()
    @State private var room = ""
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                VStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Materia")
                            .font(. caption)
                            .foregroundColor(.accentColor)
                        TextField("es.  Matematica", text: $subject)
                            .padding(12)
                            .background(Color.white.opacity(0.05))
                            .cornerRadius(10)
                    }
                    
                    VStack(alignment:  .leading, spacing: 8) {
                        Text("Ora")
                            .font(.caption)
                            .foregroundColor(.accentColor)
                        DatePicker("", selection: $time, displayedComponents: . hourAndMinute)
                            . datePickerStyle(. wheel)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Aula (opzionale)")
                            .font(.caption)
                            .foregroundColor(.accentColor)
                        TextField("es. A101", text: $room)
                            .padding(12)
                            .background(Color.white. opacity(0.05))
                            .cornerRadius(10)
                    }
                }
                . padding(16)
                .background(Color.white.opacity(0.03))
                .cornerRadius(15)
                
                Spacer()
                
                HStack(spacing: 12) {
                    Button(action: { isPresented = false }) {
                        Text("Annulla")
                            .font(.system(weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .padding(12)
                            .background(Color.white.opacity(0.1))
                            .cornerRadius(10)
                    }
                    
                    Button(action: saveLesson) {
                        Text("Aggiungi")
                            .font(.system(weight: .semibold))
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding(12)
                            .background(Color.accentColor)
                            .cornerRadius(10)
                    }
                }
            }
            .padding(16)
            .navigationTitle("Aggiungi Lezione")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Chiudi") { isPresented = false }
                }
            }
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 0, green: 0, blue:  0),
                        Color(red: 0.05, green: 0.02, blue: 0.1)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
            )
        }
        .preferredColorScheme(.dark)
    }
    
    private func saveLesson() {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        let timeString = formatter.string(from: time)
        
        let lesson = Lesson(
            subject: subject,
            time: timeString,
            room: room,
            date: Date()
        )
        
        lessonsManager.addLesson(lesson)
        isPresented = false
    }
}

#Preview {
    AddLessonModalView(isPresented: . constant(true))
        .environmentObject(LessonsManager())
}