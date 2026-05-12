//
//  PodiumStrip.swift
//  HQ
//
//  Design System molecule for showing top N leaderboard positions in a horizontal podium layout.
//

import SwiftUI

struct PodiumStrip: View {
    struct Item: Identifiable {
        let id = UUID()
        let position: Int
        let name: String
        let points: Int
        let accentColor: Color
    }
    
    let items: [Item]
    
    var body: some View {
        DSCard(
            variant: .success,
            title: "Podio",
            subtitle: "Top 3 jugadores de la jornada"
        ) {
            HStack(spacing: DSSpacing.m) {
                ForEach(items.sorted { $0.position < $1.position }) { item in
                    VStack(spacing: DSSpacing.xs) {
                        ZStack {
                            DSAvatar(icon: "person.fill", size: 64)
                            VStack {
                                Spacer()
                                HStack {
                                    Spacer()
                                    DSText("#\(item.position)", style: .labelSmall, color: DSColors.onPrimary)
                                        .padding(.horizontal, DSSpacing.xs)
                                        .padding(.vertical, 4)
                                        .background(item.accentColor)
                                        .cornerRadius(999)
                                }
                            }
                            .padding(4)
                        }
                        
                        DSText(item.name, style: .labelMedium, color: DSColors.onSurface)
                            .lineLimit(1)
                        DSText("\(item.points) pts", style: .bodySmall, color: DSColors.onSurfaceSecondary)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
    }
}

#Preview {
    PodiumStrip(items: [
        .init(position: 1, name: "User 1", points: 2000, accentColor: DSColors.warning),
        .init(position: 2, name: "User 2", points: 1800, accentColor: DSColors.primary),
        .init(position: 3, name: "User 3", points: 1500, accentColor: DSColors.secondary)
    ])
    .padding()
    .background(DSColors.background)
    .environmentObject(SessionAnalytics())
}


