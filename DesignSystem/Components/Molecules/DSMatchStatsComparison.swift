//
//  DSMatchStatsComparison.swift
//  HQ
//
//  Design System Match Stats Comparison Component
//

import SwiftUI

// MARK: - Match Form Result
enum DSMatchFormResult: Hashable {
    case win
    case draw
    case loss
}

// MARK: - Stats Comparison Model
struct DSMatchStatsComparisonModel: Hashable {
    struct Side: Hashable {
        let gf: Int
        let ga: Int
        let dif: Int
        let last5: [DSMatchFormResult] // length = 5 (recommended)
    }

    struct PercentPair: Hashable {
        let left: Int   // 0...100
        let right: Int  // 0...100
    }

    let title: String
    let left: Side
    let right: Side
    let attack: PercentPair
    let defense: PercentPair
    let efficiency: PercentPair
}

// MARK: - Match Stats Comparison View
struct DSMatchStatsComparison: View {
    let stats: DSMatchStatsComparisonModel
    /// true = datos reales (verde), false = datos demo (rojo)
    var isLiveData: Bool? = nil

    var body: some View {
        VStack(spacing: DSSpacing.s) {
            // Subtítulo "Last 5 Matches" con indicador de estado
            HStack(spacing: DSSpacing.xs) {
                if let isLive = isLiveData {
                    Circle()
                        .fill(isLive ? DSColors.success : DSColors.error)
                        .frame(width: 8, height: 8)
                }
                DSText(stats.title, style: .bodyLarge, color: DSColors.onSurfaceSecondary)
                Spacer()
            }
            .padding(.top, DSSpacing.xs)

            // Form rows con etiquetas "Local" y "Visita"
            HStack(alignment: .top, spacing: DSSpacing.l) {
                VStack(alignment: .leading, spacing: DSSpacing.xs) {
                    DSText("Local", style: .labelSmall, color: DSColors.onSurfaceSecondary)
                    formRow(stats.left.last5, alignment: .leading)
                }
                VStack(alignment: .trailing, spacing: DSSpacing.xs) {
                    DSText("Visita", style: .labelSmall, color: DSColors.onSurfaceSecondary)
                    formRow(stats.right.last5, alignment: .trailing)
                }
            }
            .frame(maxWidth: .infinity)

            VStack(spacing: DSSpacing.s) {
                DSComparisonBarRow(
                    title: "Attack",
                    leftPercent: stats.attack.left,
                    rightPercent: stats.attack.right,
                    leftColor: DSColors.error,
                    rightColor: DSColors.onSurfaceSecondary.opacity(0.55)
                )

                DSComparisonBarRow(
                    title: "Defense",
                    leftPercent: stats.defense.left,
                    rightPercent: stats.defense.right,
                    leftColor: DSColors.success.opacity(0.85),
                    rightColor: DSColors.onSurfaceSecondary.opacity(0.55)
                )

                DSComparisonBarRow(
                    title: "Efficiency",
                    leftPercent: stats.efficiency.left,
                    rightPercent: stats.efficiency.right,
                    leftColor: DSColors.success.opacity(0.85),
                    rightColor: DSColors.onSurfaceSecondary.opacity(0.55)
                )
            }
        }
        .frame(maxWidth: 340)
    }

    private func metricsColumn(side: DSMatchStatsComparisonModel.Side, alignment: HorizontalAlignment) -> some View {
        VStack(alignment: alignment, spacing: DSSpacing.m) {
            HStack(spacing: DSSpacing.l) {
                metric(title: "GF", value: side.gf, tint: DSColors.success.opacity(0.9))
                metric(title: "GA", value: side.ga, tint: DSColors.error.opacity(0.9))
                metric(title: "Dif", value: side.dif, tint: difTint(side.dif))
            }
        }
    }

    private func metric(title: String, value: Int, tint: Color) -> some View {
        VStack(spacing: DSSpacing.xs) {
            DSText(title, style: .labelMedium, color: DSColors.onSurfaceSecondary)
            ZStack {
                Circle()
                    .fill(tint.opacity(0.18))
                    .frame(width: 30, height: 30)
                Circle()
                    .stroke(tint.opacity(0.75), lineWidth: 2)
                    .frame(width: 30, height: 30)
                DSText("\(value)", style: .labelMedium, color: DSColors.onSurface)
            }
        }
    }

    private func difTint(_ dif: Int) -> Color {
        if dif > 0 { return DSColors.success }
        if dif < 0 { return DSColors.error }
        return DSColors.onSurfaceSecondary
    }

    private func formRow(_ results: [DSMatchFormResult], alignment: Alignment) -> some View {
        HStack(spacing: DSSpacing.xs) {
            ForEach(Array(results.prefix(5).enumerated()), id: \.offset) { _, r in
                formDot(r)
            }
            if results.count < 5 {
                ForEach(0..<(5 - results.count), id: \.self) { _ in
                    formDot(.draw, muted: true)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: alignment)
    }

    private func formDot(_ result: DSMatchFormResult, muted: Bool = false) -> some View {
        let (bg, icon): (Color, String) = {
            switch result {
            case .win: return (DSColors.success.opacity(0.9), "checkmark")
            case .loss: return (DSColors.error.opacity(0.9), "xmark")
            case .draw: return (DSColors.onSurfaceSecondary.opacity(0.65), "minus")
            }
        }()

        return ZStack {
            Circle()
                .fill(muted ? DSColors.onSurfaceSecondary.opacity(0.35) : bg)
                .frame(width: 22, height: 22)
            Image(systemName: icon)
                .font(.system(size: 10, weight: .bold))
                .foregroundColor(DSColors.onPrimary)
        }
    }
}

// MARK: - Comparison Bar Row
private struct DSComparisonBarRow: View {
    let title: String
    let leftPercent: Int
    let rightPercent: Int
    let leftColor: Color
    let rightColor: Color

    var body: some View {
        VStack(spacing: DSSpacing.xs) {
            DSText(title, style: .labelMedium, color: DSColors.onSurfaceSecondary)

            HStack(spacing: DSSpacing.s) {
                DSText("\(clamped(leftPercent))%", style: .labelMedium, color: DSColors.onSurfaceSecondary)

                GeometryReader { proxy in
                    let w = proxy.size.width
                    ZStack {
                        Capsule()
                            .fill(DSColors.surfaceVariant.opacity(0.7))

                        // Left fill (from left edge)
                        Capsule()
                            .fill(leftColor)
                            .frame(width: w * CGFloat(clamped(leftPercent)) / 100.0, alignment: .leading)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        // Right fill (from right edge)
                        Capsule()
                            .fill(rightColor)
                            .frame(width: w * CGFloat(clamped(rightPercent)) / 100.0, alignment: .trailing)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                    }
                }
                .frame(height: 12)

                DSText("\(clamped(rightPercent))%", style: .labelMedium, color: DSColors.onSurfaceSecondary)
            }
        }
    }

    private func clamped(_ value: Int) -> Int { min(100, max(0, value)) }
}

#Preview {
    ZStack {
        DSColors.background.ignoresSafeArea()
        DSMatchStatsComparison(
            stats: DSMatchStatsComparisonModel(
                title: "Last 5 Matches",
                left: .init(gf: 5, ga: 2, dif: 3, last5: [.win, .win, .draw, .draw, .draw]),
                right: .init(gf: 5, ga: 4, dif: 1, last5: [.draw, .win, .draw, .draw, .draw]),
                attack: .init(left: 45, right: 45),
                defense: .init(left: 82, right: 64),
                efficiency: .init(left: 60, right: 47)
            )
        )
        .padding()
    }
    .preferredColorScheme(.dark)
}
