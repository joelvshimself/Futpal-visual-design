//
//  DSPodiumShareCardStory.swift
//  HQ
//
//  Shareable Podium card (Story 9:16) inspired by Strava-style stats cards.
//

import SwiftUI

struct DSPodiumShareCardStory: View {
    let quinielaName: String?
    let periodLabel: String
    let items: [PodiumBarsStrip.Item]

    var body: some View {
        ZStack {
            background

            VStack(spacing: 0) {
                // Header fijo arriba
                header
                    .padding(.top, 64)
                    .padding(.bottom, 32)
                    .frame(maxWidth: .infinity, alignment: .leading)

                // Contenido centrado verticalmente
                VStack(spacing: 0) {
                    DSSurface(variant: .surfaceVariant, cornerRadius: 28, padding: DSSpacing.l) {
                        VStack(alignment: .leading, spacing: DSSpacing.m) {
                            HStack(alignment: .center) {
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

                            // Story (vertical 9:16): escala 1.2 para mejor visibilidad
                            PodiumBarsStrip(items: items, progress: 1.0)
                                .scaleEffect(1.2)
                                .padding(.top, DSSpacing.s)
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                .layoutPriority(1)

                // Footer fijo abajo
                footer
                    .padding(.top, 32)
                    .padding(.bottom, 64)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(.horizontal, 44)
        }
        // important: stable dark appearance in renders
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: DSSpacing.s) {
            HStack(alignment: .center) {
                DSText("PODIO EN VIVO", style: .labelLarge, color: DSColors.onSurfaceSecondary)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(DSColors.onSurface.opacity(0.08))
                    .cornerRadius(999)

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

            if let quinielaName, !quinielaName.isEmpty {
                DSText(quinielaName, style: .headlineLarge, color: DSColors.onSurface)
                    .lineLimit(2)
            } else {
                DSText("Mi quiniela", style: .headlineLarge, color: DSColors.onSurface)
            }

            DSText("¿Quién se queda con el #1 hoy?", style: .bodyLarge, color: DSColors.onSurfaceSecondary)
                .lineLimit(2)
        }
    }

    private var footer: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                DSText("fut-pal.com", style: .labelLarge, color: DSColors.onSurface)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(DSColors.onSurface.opacity(0.08))
                    .cornerRadius(999)

                Spacer(minLength: 0)

                DSText("Juega por diversión. +18", style: .labelMedium, color: DSColors.onSurfaceSecondary)
            }

            DSText("Sin letra chiquita: comparte solo el podio, tal cual va.", style: .bodySmall, color: DSColors.onSurfaceSecondary)
                .opacity(0.9)
        }
    }

    private var background: some View {
        ZStack {
            DSColors.background

            LinearGradient(
                colors: [
                    DSColors.accent.opacity(0.25),
                    DSColors.primary.opacity(0.18),
                    DSColors.background.opacity(0.90)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            // subtle glow blobs (Strava-ish)
            Circle()
                .fill(DSColors.warning.opacity(0.18))
                .frame(width: 520, height: 520)
                .blur(radius: 50)
                .offset(x: -220, y: -520)

            Circle()
                .fill(DSColors.primary.opacity(0.16))
                .frame(width: 620, height: 620)
                .blur(radius: 60)
                .offset(x: 260, y: -420)

            Circle()
                .fill(DSColors.success.opacity(0.16))
                .frame(width: 680, height: 680)
                .blur(radius: 70)
                .offset(x: 240, y: 520)
        }
        .ignoresSafeArea()
    }
}

#Preview {
    DSPodiumShareCardStory(
        quinielaName: "Champions 25/26",
        periodLabel: "Jornada actual",
        items: [
            .init(position: 1, name: "Joel", maxHeight: 400, points: 21),
            .init(position: 2, name: "Ana", maxHeight: 320, points: 18),
            .init(position: 3, name: "Luis", maxHeight: 280, points: 15)
        ]
    )
    .frame(width: 360, height: 640)
    .environmentObject(SessionAnalytics())
}
