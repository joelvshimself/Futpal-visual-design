import SwiftUI
import Foundation

/// Match card molecule displaying teams, score, status and picks.
struct DSMatchCard: View {
    let match: MatchData
    var onTap: (() -> Void)?

    private var scoreText: String {
        "\(match.localGoals) : \(match.visitGoals)"
    }

    private var isLive: Bool {
        match.status.lowercased().contains("live")
    }

    var body: some View {
        let card = DSSurface(variant: .surface, cornerRadius: 18, padding: 0) {
            VStack(spacing: DSSpacing.m) {
                topMeta
                HStack(alignment: .center, spacing: DSSpacing.l) {
                    teamBadge(team: match.localTeam)
                    centerStack
                    teamBadge(team: match.visitTeam)
                }
                bottomDelta
            }
            .padding(DSSpacing.l)
            .frame(maxWidth: 347)
            .background(
                DSColors.surfaceVariant
                    .overlay(
                        textureLayer
                            .blendMode(.overlay)
                            .opacity(0.22)
                    )
            )
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .clipped()
        }
        // Limitar ancho máximo para que no se expanda demasiado
        .frame(maxWidth: 300)
        .frame(maxWidth: .infinity, alignment: .center)

        if let onTap = onTap {
            card.onTapGesture { onTap() }
        } else {
            card
        }
    }

    private func teamLogoURL(apiTeamId: Int) -> URL? {
        let baseURLString = Secrets.getAPIBASEURL()
        let cleanBaseURL = baseURLString.hasSuffix("/") ? String(baseURLString.dropLast()) : baseURLString
        return URL(string: "\(cleanBaseURL)/public/images/teams/\(apiTeamId).png")
    }

    private func teamBadge(team: TeamData) -> some View {
        let url = teamLogoURL(apiTeamId: team.apiTeamId)

        return VStack(spacing: 6) {
            ZStack {
                Circle()
                    .fill(DSColors.accent.opacity(0.14))
                    .frame(width: 70, height: 70)
                    .blur(radius: 10)
                Circle()
                    .fill(DSColors.primary.opacity(0.18))
                    .frame(width: 60, height: 60)

                Circle()
                    .fill(DSColors.surface)
                    .frame(width: 58, height: 58)
                    .overlay {
                        AsyncImage(url: url) { phase in
                            switch phase {
                            case .success(let image):
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .padding(10)
                            case .empty:
                                ProgressView()
                                    .tint(DSColors.onSurfaceSecondary)
                            case .failure:
                                Text(initials(from: team.nameTeam))
                                    .font(.system(size: 18, weight: .bold))
                                    .foregroundColor(DSColors.onSurface)
                            @unknown default:
                                Text(initials(from: team.nameTeam))
                                    .font(.system(size: 18, weight: .bold))
                                    .foregroundColor(DSColors.onSurface)
                            }
                        }
                    }
                    .shadow(color: DSColors.accent.opacity(0.35), radius: 6, x: 0, y: 2)
            }
            DSText(team.shortTeam, style: .labelMedium, color: DSColors.onSurfaceSecondary)
        }
    }

    private var centerStack: some View {
        VStack(spacing: 8) {
            DSText(scoreText, style: .displaySmall, color: DSColors.onSurface)
            Capsule()
                .fill(isLive ? DSColors.accent.opacity(0.15) : DSColors.surface)
                .frame(height: 34)
                .overlay(
                    HStack(spacing: 6) {
                        if isLive {
                            DSIcon("dot.radiowaves.left.and.right", size: .small, color: DSColors.accent)
                            DSText("Live", style: .labelLarge, color: DSColors.accent)
                        } else {
                            DSText("VS", style: .labelMedium, color: DSColors.onSurfaceSecondary)
                        }
                    }
                )
        }
        .frame(width: 140)
    }

    private func initials(from name: String) -> String {
        let parts = name.split(separator: " ")
        let initials = parts.prefix(2).compactMap { $0.first }
        return String(initials).uppercased()
    }

    private var scoreDeltaText: String {
        let delta = match.localGoals - match.visitGoals
        if delta == 0 { return "Empate" }
        return delta > 0 ? "+\(delta) local" : "+\(-delta) visita"
    }

    private var topMeta: some View {
        HStack {
            DSText(match.dateMatch, style: .labelMedium, color: DSColors.onSurfaceSecondary)
            Spacer()
        }
    }

    private var bottomDelta: some View {
        HStack {
            DSText(scoreDeltaText, style: .headlineSmall, color: DSColors.primary)
            Spacer()
        }
    }

    // Texture using diagonal strokes, no gradients
    private var textureLayer: some View {
        Canvas { ctx, size in
            let spacing: CGFloat = 14
            var path = Path()
            for x in stride(from: -size.height, through: size.width, by: spacing) {
                path.move(to: CGPoint(x: x, y: 0))
                path.addLine(to: CGPoint(x: x + size.height, y: size.height))
            }

            ctx.stroke(
                path,
                with: .color(DSColors.accent.opacity(0.22)),
                style: StrokeStyle(lineWidth: 1)
            )
        }
        .clipped()
        .allowsHitTesting(false)
    }
}

#Preview {
    let match = MatchData(
        matchId: 1,
        localTeam: TeamData(idTeam: 1, apiTeamId: 1, nameTeam: "Chelsea", aliasTeam: "Chelsea", shortTeam: "CHE"),
        visitTeam: TeamData(idTeam: 2, apiTeamId: 2, nameTeam: "Bayern", aliasTeam: "Bayern", shortTeam: "BAY"),
        dateMatch: "2025-06-20T06:30:00Z",
        localGoals: 2,
        visitGoals: 2,
        status: "live",
        tournamentId: nil
    )

    VStack {
        DSMatchCard(match: match)
    }
    .padding()
    .background(DSColors.background)
    .preferredColorScheme(.dark)
}
