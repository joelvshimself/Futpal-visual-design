//
//  DSSelectableCard.swift
//  HQ
//
//  Design System Selectable Card Component
//

import SwiftUI

struct DSSelectableCard: View {
    let icon: String
    let title: String
    let subtitle: String?
    let imageURL: URL?
    let isSelected: Bool
    let action: () -> Void
    
    init(
        icon: String,
        title: String,
        subtitle: String? = nil,
        imageURL: URL? = nil,
        isSelected: Bool = false,
        action: @escaping () -> Void
    ) {
        self.icon = icon
        self.title = title
        self.subtitle = subtitle
        self.imageURL = imageURL
        self.isSelected = isSelected
        self.action = action
    }
    
    private var iconColor: Color {
        isSelected ? DSColors.onPrimary : DSColors.onSurfaceSecondary
    }
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: DSSpacing.xs) {
                // Icono o imagen remota (logo de liga)
                if let url = imageURL {
                    AsyncImage(url: url) { phase in
                        switch phase {
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFit()
                                .frame(width: 56, height: 56)
                        case .empty:
                            ProgressView()
                                .tint(iconColor)
                                .frame(width: 56, height: 56)
                        case .failure:
                            DSIcon(icon, size: .large, color: iconColor)
                        @unknown default:
                            DSIcon(icon, size: .large, color: iconColor)
                        }
                    }
                    .frame(width: 56, height: 56)
                } else {
                    DSIcon(
                        icon,
                        size: .large,
                        color: iconColor
                    )
                }
                
                // Título
                DSText(
                    title,
                    style: .labelMedium,
                    color: isSelected ? DSColors.onPrimary : DSColors.onSurface
                )
                .multilineTextAlignment(.center)
                .lineLimit(2)
                
                // Subtítulo opcional
                if let subtitle = subtitle {
                    DSText(
                        subtitle,
                        style: .bodySmall,
                        color: isSelected ? DSColors.onPrimary.opacity(0.8) : DSColors.onSurfaceSecondary
                    )
                    .multilineTextAlignment(.center)
                    .lineLimit(1)
                }
            }
            .frame(minWidth: 120)
            .frame(maxWidth: .infinity)
            .padding(.vertical, DSSpacing.m)
            .padding(.horizontal, DSSpacing.s)
            .background(isSelected ? DSColors.primary : DSColors.surfaceVariant)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(
                        isSelected ? DSColors.primary : Color.clear,
                        lineWidth: isSelected ? 2 : 0
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    VStack(spacing: 16) {
        HStack(spacing: 12) {
            DSSelectableCard(
                icon: "trophy.fill",
                title: "Torneo Completo",
                isSelected: true,
                action: {}
            )
            
            DSSelectableCard(
                icon: "calendar",
                title: "Semanal",
                isSelected: false,
                action: {}
            )
        }
        
        HStack(spacing: 12) {
            DSSelectableCard(
                icon: "soccerball",
                title: "Premier League",
                subtitle: "2025",
                isSelected: false,
                action: {}
            )
            
            DSSelectableCard(
                icon: "soccerball",
                title: "Clausura 2026",
                subtitle: "Activa",
                isSelected: true,
                action: {}
            )
        }
    }
    .padding()
    .background(DSColors.background)
    .preferredColorScheme(.dark)
}
