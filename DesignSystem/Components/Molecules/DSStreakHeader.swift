//
//  DSStreakHeader.swift
//  HQ
//
//  Design System Streak Header Molecule
//

import SwiftUI

struct DSStreakHeader: View {
    let title: String
    let streakCount: Int
    let icon: String

    init(title: String, streakCount: Int, icon: String = "bolt.fill") {
        self.title = title
        self.streakCount = streakCount
        self.icon = icon
    }

    var body: some View {
        HStack {
            DSText(title, style: .headlineMedium, color: DSColors.onSurface)
            Spacer()
            HStack(spacing: DSSpacing.xs) {
                DSIcon(icon, size: .medium, color: DSColors.warning)
                DSText("\(streakCount)", style: .bodyMedium, color: DSColors.onSurface)
            }
            .padding(.trailing, DSSpacing.s)
        }
    }
}

#Preview {
    DSStreakHeader(title: "Tu racha semanal", streakCount: 5)
        .padding()
        .background(DSColors.background)
        .preferredColorScheme(.dark)
}
