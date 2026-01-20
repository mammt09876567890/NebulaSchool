//
//  ContentView.swift
//  NebulaSchool
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var stateManager: StateManager
    @EnvironmentObject var themeManager: ThemeManager
    @EnvironmentObject var lessonsManager:  LessonsManager
    @EnvironmentObject var gradesManager:  GradesManager
    @EnvironmentObject var deadlinesManager: DeadlinesManager
    
    @State private var showLessonModal = false
    @State private var showGradeModal = false
    @State private var showDeadlineModal = false
    @State private var showThemeSelector = false
    
    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0, green: 0, blue: 0),
                    Color(red: 0.05, green: 0.02, blue: 0.1)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                HeaderView(showThemeSelector: $showThemeSelector)
                    .padding()
                
                // Main Content
                ScrollView {
                    VStack(spacing: 16) {
                        HStack(spacing: 16) {
                            // Oggi Section
                            OggiSectionView(showModal: $showLessonModal)
                                .frame(maxWidth: .infinity)
                            
                            VStack(spacing: 16) {
                                // Voti Section
                                VotiSectionView(showModal: $showGradeModal)
                                    .frame(maxHeight: . infinity)
                                
                                // Scadenze Section
                                ScadenzeSection(showModal: $showDeadlineModal)
                                    . frame(maxHeight: .infinity)
                            }
                            . frame(maxWidth: .infinity)
                        }
                        .frame(minHeight: 500)
                    }
                    .padding()
                }
            }
            
            // Notification Toast
            NotificationToastView()
                .padding()
        }
        .sheet(isPresented: $showLessonModal) {
            AddLessonModalView(isPresented: $showLessonModal)
                .environmentObject(lessonsManager)
        }
        .sheet(isPresented: $showGradeModal) {
            AddGradeModalView(isPresented: $showGradeModal)
                .environmentObject(gradesManager)
        }
        .sheet(isPresented: $showDeadlineModal) {
            AddDeadlineModalView(isPresented: $showDeadlineModal)
                .environmentObject(deadlinesManager)
        }
        .sheet(isPresented: $showThemeSelector) {
            ThemeSelectorView(isPresented: $showThemeSelector)
                .environmentObject(themeManager)
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(StateManager())
        .environmentObject(ThemeManager())
        .environmentObject(LessonsManager())
        .environmentObject(GradesManager())
        .environmentObject(DeadlinesManager())
}