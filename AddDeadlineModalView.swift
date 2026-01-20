//
//  AddDeadlineModalView.swift
//  NebulaSchool
//

import SwiftUI

struct AddDeadlineModalView: View {
    @EnvironmentObject var deadlinesManager: DeadlinesManager
    @Binding var isPresented: Bool
    
    @State private var title = ""
    @State private var date = Date()
    @State private var description = ""
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                VStack(spacing: 16) {
                    VStack(alignment:  .leading, spacing: 8) {
                        Text("Titolo")
                            .font(. caption)
                            .foregroundColor(.accentColor)
                        TextField("es. Consegna relazione", text: $title)
                            .padding(12)
                            .background(Color.white. opacity(0.05))
                            .cornerRadius(10)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Data")
                            .font(.caption)
                            .foregroundColor(.accentColor)
                        DatePicker("", selection: $date, displayedComponents: .date)
                            .datePickerStyle(.graphical)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Descrizione (opzionale)")
                            . font(.caption)
                            . foregroundColor(.accentColor)
                        TextEditor(text: $description)
                            .padding(12)
                            .background(Color.white.opacity(0.05))
                            .cornerRadius(10)
                            .frame(height: 100)
                    }
                }
                .padding(16)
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
                    
                    Button(action:  saveDeadline) {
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
            .navigationTitle("Aggiungi Scadenza")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Chiudi") { isPresented = false }
                }
            }
            .background(
                LinearGradient(
                    gradient: Gradient(colors:  [
                        Color(red:  0, green: 0, blue: 0),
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
    
    private func saveDeadline() {
        let deadline = Deadline(
            title: title,
            date:  date,
            description: description,
            completed: false
        )
        
        deadlinesManager.addDeadline(deadline)
        isPresented = false
    }
}

#Preview {
    AddDeadlineModalView(isPresented: .constant(true))
        .environmentObject(DeadlinesManager())
}