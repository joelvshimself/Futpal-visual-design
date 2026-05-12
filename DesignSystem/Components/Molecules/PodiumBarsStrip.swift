//
//  PodiumBarsStrip.swift
//  HQ
//
//  Molecule used to display podium bars for top N users.
//

import SwiftUI

struct PodiumBarsStrip: View {
    struct Item: Identifiable {
        let id = UUID()
        let position: Int
        let name: String
        let maxHeight: CGFloat
        let points: Int
    }

    let items: [Item]
    let progress: CGFloat

    var body: some View {
        HStack(alignment: .bottom, spacing: DSSpacing.s) {
            ForEach(items.sorted { $0.position < $1.position }) { item in
                VStack(spacing: DSSpacing.xs) {
                    DSText(item.name, style: .bodyMedium, color: DSColors.onSurface)
                        .lineLimit(2)
                        .multilineTextAlignment(.center)
                        .minimumScaleFactor(0.7)
                        .frame(maxWidth: .infinity)
                        .fixedSize(horizontal: false, vertical: true)

                    DSText("\(item.points) pts", style: .bodySmall, color: DSColors.onSurfaceSecondary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)

                    ZStack(alignment: .bottom) {
                        RoundedRectangle(cornerRadius: 14)
                            .fill(
                                LinearGradient(
                                    colors: [DSColors.success, DSColors.background],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .frame(width: 80, height: item.maxHeight * progress)
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(DSColors.onSurface.opacity(0.6), lineWidth: 1)
                            )

                        if progress > 0.3 {
                            VStack {
                                DSText("\(item.position)", style: .headlineSmall, color: DSColors.background)
                                Spacer()
                            }
                            .frame(height: item.maxHeight * progress)
                            .transition(.opacity)
                        }
                    }
                    .frame(height: item.maxHeight, alignment: .bottom)
                }
                .frame(maxWidth: .infinity)
            }
        }
    }
}

#Preview {
    PodiumBarsStrip(
        items: [
            .init(position: 2, name: "User2", maxHeight: 320, points: 1800),
            .init(position: 1, name: "User1", maxHeight: 409, points: 2000),
            .init(position: 3, name: "User3", maxHeight: 280, points: 1500)
        ],
        progress: 1.0
    )
    .padding()
    .background(DSColors.background)
    .environmentObject(SessionAnalytics())
}
