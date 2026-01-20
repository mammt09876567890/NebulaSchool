//
//  AddGradeModalView.swift
//  NebulaSchool
//

import SwiftUI

struct AddGradeModalView: View {
    @EnvironmentObject var gradesManager: GradesManager
    @Binding var isPresented: Bool
    
    @State private var subject = ""
    @State private var value = 6. 0
    @State private var type = ""
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                VStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Materia")
                            .font(.caption)
                            .foregroundColor(.accentColor)
                        TextField("es.  Matematica", text: $subject)
                            .padding(12)
                            .background(Color.white.opacity(0.05))
                            .cornerRadius(10)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Voto")
                                .font(.caption)
                                .foregroundColor(.accentColor)
                            
                            Spacer()
                            
                            Text(String(format: "%.1f", value))
                                .font(. system(size: 18, weight: .semibold))
                                .foregroundColor(.accentColor)
                        }
                        
                        Slider(value: $value, in: 1...10, step: 0.5)
                            .accentColor(. accentColor)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Tipo (opzionale)")
                            . font(.caption)
                            . foregroundColor(.accentColor)
                        TextField("es.  Verifica", text: $type)
                            .padding(12)
                            .background(Color.white.opacity(0.05))
                            .cornerRadius(10)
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
                    
                    Button(action:  saveGrade) {
                        Text("Aggiungi")
                            .font(.system(weight: .semibold))
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            . padding(12)
                            . background(Color.accentColor)
                            .cornerRadius(10)
                    }
                }
            }
            .padding(16)
            .navigationTitle("Aggiungi Voto")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Chiudi") { isPresented = false }
                }
            }
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 0, green: 0, blue: 0),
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
    
    private func saveGrade() {
        let grade = Grade(
            subject: subject,
            value: value,
            type: type,
            date: Date()
        )
        
        gradesManager.addGrade(grade)
        isPresented = false
    }
}

#Preview {
    AddGradeModalView(isPresented: .constant(true))
        .environmentObject(GradesManager())
}