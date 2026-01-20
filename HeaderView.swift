//
//  HeaderView.swift
//  NebulaSchool
//

import SwiftUI

struct HeaderView: View {
    @EnvironmentObject var stateManager:  StateManager
    @State private var currentTime = ""
    @State private var currentDate = ""
    @Binding var showThemeSelector: Bool
    
    var body: some View {
        VStack(spacing:  12) {
            HStack(spacing: 16) {
                // Logo
                HStack(spacing: 8) {
                    Image(systemName: "cube.transparent")
                        .font(.system(size: 24))
                        .foregroundColor(.accentColor)
                        .padding(8)
                        .background(Color.accentColor.opacity(0.1))
                        .cornerRadius(10)
                    
                    Text("Nebula School")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.accentColor)
                }
                
                Spacer()
                
                // Time Display
                VStack(alignment: .center, spacing: 4) {
                    Text(currentTime)
                        .font(.system(size: 16, weight: .semibold, design: .monospaced))
                    Text(currentDate)
                        .font(.caption)
                        .opacity(0.7)
                }
                
                Spacer()
                
                // Theme Selector Button
                Button(action: { showThemeSelector = true }) {
                    Image(systemName: "sun.max.fill")
                        .font(.system(size: 18))
                        .foregroundColor(.accentColor)
                        .padding(8)
                        .background(Color.white. opacity(0.05))
                        .cornerRadius(10)
                }
            }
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
        .onAppear {
            updateDateTime()
            Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
                updateDateTime()
            }
        }
    }
    
    private func updateDateTime() {
        let now = Date()
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "it_IT")
        
        formatter.dateFormat = "HH:mm"
        currentTime = formatter.string(from: now)
        
        formatter.dateFormat = "EEEE, dd MMMM yyyy"
        currentDate = formatter.string(from: now).capitalized
    }
}

#Preview {
    HeaderView(showThemeSelector: .constant(false))
        .environmentObject(StateManager())
}