import SwiftUI
import Foundation
import TipKit

/// Match card picker type
enum DSMatchCardPickerType: String {
    case lev = "LEV"
    case exact = "Exact"
}

/// LEV selection enum for winner selection
enum DSMatchCardPickerLEVSelection {
    case local
    case visit
    case draw
}

/// Match card picker molecule displaying teams, score, status and picks with picker type.
struct DSMatchCardPicker: View {
    let match: MatchData
    let pickerType: DSMatchCardPickerType
    /// Cuando es modo LEV, opcionalmente se muestra "Ronda X" al lado de LEV.
    var roundNumber: Int?
    var onTap: (() -> Void)?
    /// When true, shows the onboarding tip "make your pick with intelligence" (LEV or 310).
    var showOnboardingTip: Bool = false

    // Bindings for exact mode
    @Binding private var exactLocal: Int
    @Binding private var exactVisit: Int

    // Binding for LEV mode
    @Binding private var levSelection: DSMatchCardPickerLEVSelection?

    // Callbacks (optional, for backward compatibility)
    var onLocalTeamTap: (() -> Void)?
    var onVisitTeamTap: (() -> Void)?
    var onDrawTap: (() -> Void)?

    // Initializer for exact mode
    init(match: MatchData, pickerType: DSMatchCardPickerType, exactLocal: Binding<Int>, exactVisit: Binding<Int>, roundNumber: Int? = nil, showOnboardingTip: Bool = false, onTap: (() -> Void)? = nil, onLocalTeamTap: (() -> Void)? = nil, onVisitTeamTap: (() -> Void)? = nil, onDrawTap: (() -> Void)? = nil) {
        self.match = match
        self.pickerType = pickerType
        self.roundNumber = roundNumber
        self.showOnboardingTip = showOnboardingTip
        self._exactLocal = exactLocal
        self._exactVisit = exactVisit
        self._levSelection = .constant(nil)
        self.onTap = onTap
        self.onLocalTeamTap = onLocalTeamTap
        self.onVisitTeamTap = onVisitTeamTap
        self.onDrawTap = onDrawTap
    }

    // Initializer for LEV mode
    init(match: MatchData, pickerType: DSMatchCardPickerType, levSelection: Binding<DSMatchCardPickerLEVSelection?>, roundNumber: Int? = nil, showOnboardingTip: Bool = false, onTap: (() -> Void)? = nil, onLocalTeamTap: (() -> Void)? = nil, onVisitTeamTap: (() -> Void)? = nil, onDrawTap: (() -> Void)? = nil) {
        self.match = match
        self.pickerType = pickerType
        self.roundNumber = roundNumber
        self.showOnboardingTip = showOnboardingTip
        self._exactLocal = .constant(0)
        self._exactVisit = .constant(0)
        self._levSelection = levSelection
        self.onTap = onTap
        self.onLocalTeamTap = onLocalTeamTap
        self.onVisitTeamTap = onVisitTeamTap
        self.onDrawTap = onDrawTap
    }

    private var scoreText: String {
        "\(match.localGoals) : \(match.visitGoals)"
    }

    private var isLive: Bool {
        match.status.lowercased().contains("live")
    }

    var body: some View {
        let card = DSSurface(variant: .surface, cornerRadius: 18, padding: 0) {
            VStack(spacing: 0) {
                topMeta
                HStack(alignment: .center, spacing: DSSpacing.xs) {
                    if pickerType == .lev {
                        Button(action: {
                            levSelection = levSelection == .local ? nil : .local
                            onLocalTeamTap?()
                        }) {
                            teamBadgeContent(team: match.localTeam, isSelected: levSelection == .local)
                        }
                        .buttonStyle(PlainButtonStyle())
                    } else {
                        teamBadgeContent(team: match.localTeam, isSelected: false)
                    }
                    centerStack
                    if pickerType == .lev {
                        Button(action: {
                            levSelection = levSelection == .visit ? nil : .visit
                            onVisitTeamTap?()
                        }) {
                            teamBadgeContent(team: match.visitTeam, isSelected: levSelection == .visit)
                        }
                        .buttonStyle(PlainButtonStyle())
                    } else {
                        teamBadgeContent(team: match.visitTeam, isSelected: false)
                    }
                }
                Capsule()
                    .fill(DSColors.surface)
                    .frame(height: 34)
                    .overlay(
                        DSText("VS", style: .labelMedium, color: DSColors.onSurfaceSecondary)
                    ).padding(.top, DSSpacing.m)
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


        let cardView: AnyView = {
            if let onTap = onTap {
                return AnyView(card.onTapGesture { onTap() })
            } else {
                return AnyView(card)
            }
        }()

        if showOnboardingTip, #available(iOS 17.0, *) {
            return AnyView(
                VStack(spacing: DSSpacing.s) {
                    TipView(MakePickWithIntelligenceTip())
                        .onboardingTipBorder()
                    cardView
                }
            )
        }
        return AnyView(cardView)
    }

    private func teamLogoURL(apiTeamId: Int) -> URL? {
        let baseURLString = Secrets.getAPIBASEURL()
        let cleanBaseURL = baseURLString.hasSuffix("/") ? String(baseURLString.dropLast()) : baseURLString
        return URL(string: "\(cleanBaseURL)/public/images/teams/\(apiTeamId).png")
    }

    private func teamBadgeContent(team: TeamData, isSelected: Bool = false) -> some View {
        let url = teamLogoURL(apiTeamId: team.apiTeamId)
        let isLEV = pickerType == .lev
        let sizeMultiplier: CGFloat = isLEV ? 1.43 : 1.0

        return VStack(spacing: 6 * sizeMultiplier) {
            ZStack {
                Circle()
                    .fill(isSelected ? DSColors.primary.opacity(0.25) : DSColors.accent.opacity(0.14))
                    .frame(width: 70 * sizeMultiplier, height: 70 * sizeMultiplier)
                    .blur(radius: 10 * sizeMultiplier)
                Circle()
                    .fill(isSelected ? DSColors.primary.opacity(0.3) : DSColors.primary.opacity(0.18))
                    .frame(width: 60 * sizeMultiplier, height: 60 * sizeMultiplier)

                Circle()
                    .fill(DSColors.surface)
                    .frame(width: 58 * sizeMultiplier, height: 58 * sizeMultiplier)
                    .overlay(
                        Circle()
                            .stroke(isSelected ? DSColors.primary : Color.clear, lineWidth: 3)
                    )
                    .overlay {
                        AsyncImage(url: url) { phase in
                            switch phase {
                            case .success(let image):
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .padding(10 * sizeMultiplier)
                            case .empty:
                                ProgressView()
                                    .tint(DSColors.onSurfaceSecondary)
                            case .failure:
                                Text(initials(from: team.nameTeam))
                                    .font(.system(size: 18 * sizeMultiplier, weight: .bold))
                                    .foregroundColor(DSColors.onSurface)
                            @unknown default:
                                Text(initials(from: team.nameTeam))
                                    .font(.system(size: 18 * sizeMultiplier, weight: .bold))
                                    .foregroundColor(DSColors.onSurface)
                            }
                        }
                    }
                    .shadow(color: isSelected ? DSColors.primary.opacity(0.5) : DSColors.accent.opacity(0.35), radius: isSelected ? 8 * sizeMultiplier : 6 * sizeMultiplier, x: 0, y: 2 * sizeMultiplier)
            }
            DSText(team.shortTeam, style: .labelMedium, color: isSelected ? DSColors.primary : DSColors.onSurfaceSecondary)
        }
    }

    private func drawBadgeContent(isSelected: Bool = false) -> some View {
        let sizeMultiplier: CGFloat = 1.3 // drawBadge solo se usa en LEV, así que siempre es 30% más grande

        return VStack(spacing: 5 * sizeMultiplier) {
            ZStack {
                Circle()
                    .fill(isSelected ? DSColors.primary.opacity(0.25) : DSColors.accent.opacity(0.14))
                    .frame(width: 63 * sizeMultiplier, height: 63 * sizeMultiplier)
                    .blur(radius: 9 * sizeMultiplier)
                Circle()
                    .fill(isSelected ? DSColors.primary.opacity(0.3) : DSColors.primary.opacity(0.18))
                    .frame(width: 54 * sizeMultiplier, height: 54 * sizeMultiplier)

                Circle()
                    .fill(DSColors.surface)
                    .frame(width: 52 * sizeMultiplier, height: 52 * sizeMultiplier)
                    .overlay(
                        Circle()
                            .stroke(isSelected ? DSColors.primary : Color.clear, lineWidth: 3)
                    )
                    .overlay {
                        DSIcon("flag.2.crossed", size: .medium, color: isSelected ? DSColors.primary : DSColors.onSurface.opacity(0.88))
                    }
                    .shadow(color: isSelected ? DSColors.primary.opacity(0.5) : DSColors.accent.opacity(0.35), radius: isSelected ? 7 * sizeMultiplier : 5 * sizeMultiplier, x: 0, y: 2 * sizeMultiplier)
            }

        }
    }

    private var centerStack: some View {
        Group {
            if pickerType == .exact {
                // Wheel pickers para tipo Exact
                HStack(alignment: .top, spacing: 0) {
                    VStack(spacing: 0) {
                        Spacer()
                            .frame(height: 18)
                        // Wheel Picker para equipo local
                    // Wheel Picker para equipo local
                    Picker("Score Local", selection: $exactLocal) {
                        ForEach(0...10, id: \.self) { number in
                            Text("\(number)")
                                .tag(number)
                                .foregroundColor(DSColors.onSurface)
                        }
                    }
                    .pickerStyle(.wheel)
                    .frame(width: 70, height: 110)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(DSColors.surface.opacity(0.9))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(DSColors.onSurfaceSecondary.opacity(0.3), lineWidth: 1)
                            )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(exactLocal > 0 ? DSColors.primary : Color.clear, lineWidth: 2)
                    )
                    }

                    // Separador ":" centrado verticalmente independientemente
                    VStack {
                        Spacer()
                        Text(":")
                            .font(.system(size: 36, weight: .heavy))
                            .foregroundColor(DSColors.onSurface)
                        Spacer()
                    }
                    .frame(width: 20, height: 136)

                    VStack(spacing: 0) {
                        Spacer()
                            .frame(height: 18)
                        // Wheel Picker para equipo visitante
                        Picker("Score Visit", selection: $exactVisit) {
                        ForEach(0...10, id: \.self) { number in
                            Text("\(number)")
                                .tag(number)
                                .foregroundColor(DSColors.onSurface)
                        }
                    }
                    .pickerStyle(.wheel)
                    .frame(width: 70, height: 110)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(DSColors.surface.opacity(0.9))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(DSColors.onSurfaceSecondary.opacity(0.3), lineWidth: 1)
                            )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(exactVisit > 0 ? DSColors.primary : Color.clear, lineWidth: 2)
                    )
                    }
                }
            } else {
                // Vista para tipo LEV con drawBadge
                Button(action: {
                    levSelection = levSelection == .draw ? nil : .draw
                    onDrawTap?()
                }) {
                    drawBadgeContent(isSelected: levSelection == .draw)
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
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
        HStack(spacing: 6) {
            DSText(match.dateMatch, style: .labelSmall, color: DSColors.onSurfaceSecondary)
            Spacer()
            // Tipo de picker y, en LEV, indicador de ronda
            HStack(spacing: 6) {
                if pickerType == .lev, let round = roundNumber {
                    DSText("Ronda \(round)", style: .labelSmall, color: DSColors.onSurfaceSecondary)
                }
                DSText(pickerType.rawValue, style: .labelSmall, color: DSColors.primary)
            }
        }
        .padding(.vertical, 4)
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

    VStack(spacing: 20) {
        DSMatchCardPicker(match: match, pickerType: .lev, levSelection: .constant(nil))
        DSMatchCardPicker(match: match, pickerType: .exact, exactLocal: .constant(0), exactVisit: .constant(0))
    }
    .padding()
    .background(DSColors.background)
    .preferredColorScheme(.dark)
}
