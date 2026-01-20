//
//  ThemeSelectorView.swift
//  NebulaSchool
//

import SwiftUI

struct ThemeSelectorView: View {
    @EnvironmentObject var themeManager: ThemeManager
    @Binding var isPresented: Bool
    
    let themes:  [String: Color] = [
        "Neon Blue": Color(red: 0, green: 0.85, blue: 1),
        "Cyber Pink": Color(red: 1, green: 0, blue: 0.43),
        "Emerald Green": Color(red: 0, green: 1, blue: 0.53),
        "Amber Gold": Color(red: 1, green: 0.72, blue: 0),
        "Cosmic Purple": Color(red: 0.55, green: 0.35, blue: 0.96)
    ]
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                VStack(spacing: 12) {
                    ForEach(Array(themes.enumerated()), id: \.offset) { index, theme in
                        ThemeOptionView(
                            name: theme.key,
                            color: theme.value,
                            isSelected: themeManager.currentTheme == theme.key
                        ) {
                            themeManager.applyTheme(theme.key)
                        }
                    }
                }
                . padding(16)
                .background(Color.white.opacity(0.03))
                .cornerRadius(15)
                
                Spacer()
                
                Button(action: { isPresented = false }) {
                    Text("Chiudi")
                        . font(.system(weight: .semibold))
                        .frame(maxWidth: .infinity)
                        .padding(12)
                        .background(Color.accentColor)
                        .foregroundColor(.black)
                        .cornerRadius(10)
                }
            }
            .padding(16)
            .navigationTitle("Seleziona Tema")
            .navigationBarTitleDisplayMode(.inline)
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 0, green: 0, blue: 0),
                        Color(red: 0.05, green: 0.02, blue: 0.1)
                    ]),
                    startPoint: .topLeading,
                    endPoint: . bottomTrailing
                )
                .ignoresSafeArea()
            )
        }
        .preferredColorScheme(.dark)
    }
}

struct ThemeOptionView: View {
    let name: String
    let color: Color
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Circle()
                    .fill(color)
                    .frame(width: 16, height: 16)
                    .shadow(color: color.opacity(0.6), radius: 4)
                
                Text(name)
                    .foregroundColor(. white)
                
                Spacer()
                
                if isSelected {
                    Image(systemName: "checkmark")
                        .foregroundColor(color)
                        .fontWeight(.semibold)
                }
            }
            .padding(12)
            .background(isSelected ? color. opacity(0.1) : Color.white.opacity(0.02))
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    . stroke(isSelected ? color. opacity(0.5) : Color.white.opacity(0.05), lineWidth: 1)
            )
        }
    }
}

#Preview {
    ThemeSelectorView(isPresented: .constant(true))
        .environmentObject(ThemeManager())
}