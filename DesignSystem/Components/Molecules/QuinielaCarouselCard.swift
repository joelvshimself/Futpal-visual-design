import SwiftUI

/// Carousel card to showcase a Quiniela using the design system primitives.
struct QuinielaCarouselCard: View {
    let quiniela: Quiniela
    let onTap: () -> Void

    @State private var showShareSheet = false
    @State private var memberCount: Int?
    @EnvironmentObject private var viewModel: ViewModel
    @EnvironmentObject private var analytics: SessionAnalytics

    private var isAdmin: Bool {
        let userId = viewModel.currentUserId
        if let owner = quiniela.ownerId, owner == userId { return true }
        if let admin = quiniela.adminUserId, String(admin) == userId { return true }
        return false
    }

    var body: some View {
        DSSurface(variant: .surfaceVariant, cornerRadius: 20, padding: 0) {
            ZStack(alignment: .topTrailing) {
                backgroundLayer

                VStack(alignment: .leading, spacing: DSSpacing.xs) {
                    DSText(quiniela.name, style: .headlineMedium, color: DSColors.onPrimary)
                    DSText(participantsText, style: .bodySmall, color: DSColors.onPrimary.opacity(0.85))
                }
                .padding(DSSpacing.m)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
                .contentShape(Rectangle())
                .onTapGesture {
                    analytics.trackComponent(
                        "QuinielaCarouselCard",
                        action: "tap",
                        context: ["quinielaId": String(quiniela.id), "name": quiniela.name]
                    )
                    onTap()
                }

                shareButton

                if isAdmin {
                    HStack {
                        DSChip("Admin", isSelected: true, action: nil)
                            .padding(DSSpacing.s)
                        Spacer()
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    .allowsHitTesting(false)
                }
            }
            .frame(width: 260, height: 380)
        }
        .onAppear {
            if memberCount == nil {
                fetchMembersCount()
            }
        }
        .sheet(isPresented: $showShareSheet) {
            ShareSheet(activityItems: [shareMessage], applicationActivities: nil)
        }
    }

    private var backgroundImageUrl: String? {
        guard let pictureUrl = quiniela.quinielaPictureUrl, !pictureUrl.isEmpty else {
            print("[QuinielaCarouselCard] No picture URL for quiniela \(quiniela.id)")
            return nil
        }
        let baseUrl = Secrets.getAPIBASEURL()
        // Remove trailing slash from base URL if present
        let cleanBaseUrl = baseUrl.hasSuffix("/") ? String(baseUrl.dropLast()) : baseUrl
        // Ensure image URL starts with single slash
        let cleanPictureUrl = pictureUrl.hasPrefix("/") ? pictureUrl : "/\(pictureUrl)"
        // Construct final URL - this should prevent double slashes
        let finalUrl = "\(cleanBaseUrl)\(cleanPictureUrl)"
        // Remove any double slashes that might occur after protocol (https://)
        let correctedUrl = finalUrl.replacingOccurrences(of: ":///", with: "://")
        print("[QuinielaCarouselCard] Image URL for quiniela \(quiniela.id): \(correctedUrl)")
        return correctedUrl
    }

    private var placeholderView: some View {
        ZStack {
            // Fondo con gradiente sutil
            LinearGradient(
                colors: [
                    DSColors.onSurface.opacity(0.1),
                    DSColors.onSurface.opacity(0.05)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            // Logo de FutPal centrado
            Image("fpicond")
                .resizable()
                .scaledToFit()
                .frame(width: 120, height: 120)
                .opacity(0.6)
        }
        .frame(width: 260, height: 380)
    }

    private var backgroundLayer: some View {
        ZStack {
            if let imageUrlString = backgroundImageUrl, let imageUrl = URL(string: imageUrlString) {
                AsyncImage(url: imageUrl) { phase in
                    switch phase {
                    case .empty:
                        placeholderView
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                    case .failure(let error):
                        placeholderView
                            .onAppear {
                                print("[QuinielaCarouselCard] Failed to load image from \(imageUrlString): \(error.localizedDescription)")
                            }
                    @unknown default:
                        placeholderView
                    }
                }
                .frame(width: 260, height: 380)
                .clipped()
            } else {
                placeholderView
                    .onAppear {
                        if backgroundImageUrl != nil {
                            print("[QuinielaCarouselCard] Invalid URL: \(backgroundImageUrl ?? "nil")")
                        }
                    }
            }
            LinearGradient(
                colors: [
                    DSColors.background.opacity(0.05),
                    Color.black.opacity(0.65)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }

    private var shareButton: some View {
        Button {
            analytics.trackComponent(
                "QuinielaCarouselCard",
                action: "share",
                context: ["quinielaId": String(quiniela.id)]
            )
            showShareSheet = true
        } label: {
            Circle()
                .fill(Color.black.opacity(0.35))
                .frame(width: 36, height: 36)
                .overlay(
                    DSIcon("square.and.arrow.up", size: .medium, color: DSColors.onPrimary)
                )
                .shadow(color: Color.black.opacity(0.3), radius: 4, x: 0, y: 2)
        }
        .buttonStyle(.plain)
        .padding(DSSpacing.s)
        .contentShape(Rectangle())
    }

    private var shareMessage: String {
        let deepLink = quiniela.futPalJoinInviteURL
        return "I would love that you would join to this quiniela: \(quiniela.name)\n\nJoin here: \(deepLink)"
    }

    private var participantsText: String {
        if let count = memberCount {
            return "\(count) participante\(count == 1 ? "" : "s")"
        } else if let count = quiniela.players?.count {
            return "\(count) participante\(count == 1 ? "" : "s")"
        } else {
            return "— participantes"
        }
    }

    private func fetchMembersCount() {
        let base = Secrets.getAPIBASEURL()
        guard let url = URL(string: base + "/api/quinielas/\(quiniela.id)/members") else { return }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        if !viewModel.jwtToken.isEmpty {
            request.addValue("Bearer \(viewModel.jwtToken)", forHTTPHeaderField: "Authorization")
        }
        request.addValue("application/json", forHTTPHeaderField: "Accept")

        URLSession.shared.dataTask(with: request) { data, response, error in
            if let _ = error { return }
            guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode),
                  let data = data else { return }
            do {
                if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
                   let members = json["members"] as? [Any] {
                    DispatchQueue.main.async {
                        self.memberCount = members.count
                    }
                }
            } catch {
                // ignore errors to keep UI responsive
            }
        }.resume()
    }
}

#Preview {
    ZStack {
        DSColors.background.ignoresSafeArea()
        QuinielaCarouselCard(
            quiniela: Quiniela(id: "1", name: "Champions 2025", codeQuiniela: "7E6DU8"),
            onTap: {}
        )
        .environmentObject(ViewModel())
        .environmentObject(SessionAnalytics())
    }
    .preferredColorScheme(.dark)
}
