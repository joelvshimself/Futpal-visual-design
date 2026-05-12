//
//  DSPodiumShareCardSquare.swift
//  HQ
//
//  Shareable Podium card (Square 1:1) inspired by Strava-style stats cards.
//

import SwiftUI

struct DSPodiumShareCardSquare: View {
    let quinielaName: String?
    let periodLabel: String
    let items: [PodiumBarsStrip.Item]

    var body: some View {
        ZStack {
            background

            VStack(alignment: .leading, spacing: DSSpacing.m) {
                header

                DSSurface(variant: .surfaceVariant, cornerRadius: 24, padding: DSSpacing.l) {
                    VStack(alignment: .leading, spacing: DSSpacing.m) {
                        HStack {
                            DSText("PODIO", style: .labelSmall, color: DSColors.onSurfaceSecondary)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(DSColors.onSurface.opacity(0.08))
                                .cornerRadius(999)

                            Spacer(minLength: 0)

                            DSText(periodLabel, style: .labelMedium, color: DSColors.onSurfaceSecondary)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(DSColors.onSurface.opacity(0.06))
                                .cornerRadius(999)
                        }

                        // Square (cuadrado 1:1): escala 1.0 sin escalado adicional
                        PodiumBarsStrip(items: items, progress: 1.0)
                            .scaleEffect(1.25)
                            .padding(.vertical, DSSpacing.s)
                    }
                }

                footer
            }
            .padding(.horizontal, 44)
            .padding(.vertical, 44)
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 6) {
                    if let quinielaName, !quinielaName.isEmpty {
                        DSText(quinielaName, style: .headlineMedium, color: DSColors.onSurface)
                            .lineLimit(2)
                    } else {
                        DSText("Mi quiniela", style: .headlineMedium, color: DSColors.onSurface)
                    }
                    DSText("Así va el Top 3 🔥", style: .bodyLarge, color: DSColors.onSurfaceSecondary)
                        .lineLimit(1)
                }

                Spacer(minLength: 0)

                HStack(spacing: 8) {
                    Image("fpicond")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 26, height: 26)
                    DSText("FutPal", style: .labelLarge, color: DSColors.onSurface)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(DSColors.onSurface.opacity(0.08))
                .cornerRadius(999)
            }
        }
    }

    private var footer: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                DSText("fut-pal.com", style: .labelLarge, color: DSColors.onSurface)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(DSColors.onSurface.opacity(0.08))
                    .cornerRadius(999)

                Spacer(minLength: 0)

                DSText("Juega por diversión. +18", style: .labelMedium, color: DSColors.onSurfaceSecondary)
            }

            DSText("Sin letra chiquita: solo el podio, tal cual va.", style: .bodySmall, color: DSColors.onSurfaceSecondary)
                .opacity(0.9)
        }
    }

    private var background: some View {
        ZStack {
            DSColors.background

            LinearGradient(
                colors: [
                    DSColors.accent.opacity(0.22),
                    DSColors.primary.opacity(0.16),
                    DSColors.background.opacity(0.92)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Circle()
                .fill(DSColors.warning.opacity(0.16))
                .frame(width: 520, height: 520)
                .blur(radius: 55)
                .offset(x: -260, y: -360)

            Circle()
                .fill(DSColors.success.opacity(0.14))
                .frame(width: 620, height: 620)
                .blur(radius: 60)
                .offset(x: 280, y: 420)
        }
        .ignoresSafeArea()
    }
}

#Preview {
    DSPodiumShareCardSquare(
        quinielaName: "Champions 25/26",
        periodLabel: "Jornada actual",
        items: [
            .init(position: 1, name: "Joel", maxHeight: 360, points: 21),
            .init(position: 2, name: "Ana", maxHeight: 300, points: 18),
            .init(position: 3, name: "Luis", maxHeight: 260, points: 15)
        ]
    )
    .frame(width: 360, height: 360)
    .environmentObject(SessionAnalytics())
}
