//
//  DSButton.swift
//  HQ
//
//  Design System Button Component
//

import SwiftUI

struct DSButton: View {
    let title: String
    let style: ButtonStyle
    let icon: String?
    let trackingName: String?
    let action: () -> Void
    
    @EnvironmentObject private var analytics: SessionAnalytics
    
    enum ButtonStyle {
        case primary
        case secondary
        case destructive
        
        var backgroundColor: Color {
            switch self {
            case .primary: return DSColors.accent
            case .secondary: return DSColors.surface
            case .destructive: return DSColors.error
            }
        }
        
        var foregroundColor: Color {
            switch self {
            case .primary: return DSColors.onPrimary
            case .secondary: return DSColors.primary
            case .destructive: return DSColors.onPrimary
            }
        }
        
        var borderColor: Color? {
            switch self {
            case .primary, .destructive: return nil
            case .secondary: return DSColors.primary
            }
        }
    }
    
    init(
        _ title: String,
        style: ButtonStyle = .primary,
        icon: String? = nil,
        trackingName: String? = nil,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.style = style
        self.icon = icon
        self.trackingName = trackingName
        self.action = action
    }
    
    var body: some View {
        Button(action: {
            analytics.trackComponent(
                "DSButton",
                action: "tap",
                context: ["name": trackingName ?? title]
            )
            action()
            
        }) {
            HStack(spacing: DSSpacing.xs) {
                if let icon = icon {
                    DSIcon(icon, size: .medium, color: style.foregroundColor)
                }
                DSText(title, style: .labelLarge, color: style.foregroundColor)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 48)
            .background(style.backgroundColor)
            .overlay(
                Group {
                    if let borderColor = style.borderColor {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(borderColor, lineWidth: 1.5)
                    }
                }
            )
            .cornerRadius(12)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    VStack(spacing: 16) {
        DSButton("Primary Button", style: .primary, icon: "checkmark") {
            print("Primary tapped")
        }
        
        DSButton("Secondary Button", style: .secondary, icon: "pencil") {
            print("Secondary tapped")
        }
        
        DSButton("Destructive Button", style: .destructive, icon: "trash") {
            print("Destructive tapped")
        }
    }
    .padding()
    .background(DSColors.background)
    .preferredColorScheme(.dark)
    .environmentObject(SessionAnalytics())
}



