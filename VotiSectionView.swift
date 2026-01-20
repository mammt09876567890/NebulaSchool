//
//  VotiSectionView.swift
//  NebulaSchool
//

import SwiftUI

struct VotiSectionView:  View {
    @EnvironmentObject var gradesManager: GradesManager
    @Binding var showModal: Bool
    
    var average: Double {
        gradesManager.calculateAverage()
    }
    
    var body: some View {
        VStack(alignment: . leading, spacing: 16) {
            HStack {
                Text("Voti")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.accentColor)
                
                Spacer()
                
                Button(action: { showModal = true }) {
                    Image(systemName: "plus")
                        .font(.caption)
                        .foregroundColor(.accentColor)
                }
            }
            
            // Average Circle
            VStack(spacing: 12) {
                ZStack {
                    Circle()
                        .stroke(Color.white.opacity(0.1), lineWidth: 6)
                    
                    Circle()
                        .trim(from: 0, to: min(average / 10. 0, 1.0))
                        .stroke(Color.accentColor, style: StrokeStyle(lineWidth: 6, lineCap: .round))
                        .rotation3DEffect(. degrees(180), axis: (x:  0, y: 1, z: 0))
                    
                    VStack(spacing: 4) {
                        Text(String(format: "%.1f", average))
                            .font(. system(size: 28, weight: .bold))
                            .foregroundColor(.accentColor)
                        Text("Media")
                            .font(.caption)
                            .opacity(0.7)
                    }
                }
                .frame(height: 120)
            }
            
            if gradesManager.grades.isEmpty {
                VStack(spacing: 8) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 24))
                        .opacity(0.3)
                    Text("Nessun voto inserito")
                        .font(. caption)
                        .opacity(0.6)
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .padding()
            } else {
                VStack(spacing: 8) {
                    ForEach(gradesManager. grades. prefix(5)) { grade in
                        GradeItemView(grade: grade)
                    }
                }
                .frame(maxHeight: 200)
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

struct GradeItemView: View {
    let grade: Grade
    
    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text(grade. subject)
                    .font(.system(size: 14, weight: .medium))
                HStack(spacing: 8) {
                    Text(grade.date)
                        .font(.caption2)
                    if ! grade.type.isEmpty {
                        Text("•")
                            .opacity(0.5)
                        Text(grade.type)
                            .font(.caption2)
                    }
                }
                . opacity(0.6)
            }
            
            Spacer()
            
            Text(String(format: "%.1f", grade.value))
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.black)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color. accentColor)
                .cornerRadius(6)
        }
        .padding(10)
        .background(Color. white.opacity(0.02))
        .cornerRadius(10)
    }
}

#Preview {
    VotiSectionView(showModal: .constant(false))
        .environmentObject(GradesManager())
}