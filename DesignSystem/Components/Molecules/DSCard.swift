//
//  DSCard.swift
//  HQ
//
//  Design System Card Component
//

import SwiftUI

struct DSCard<Content: View>: View {
    let variant: CardVariant
    let title: String?
    let subtitle: String?
    let trailing: AnyView?
    let actions: AnyView?
    let content: () -> Content
    
    enum CardVariant {
        case `default`
        case info
        case warning
        case success
        
        var backgroundColor: Color {
            switch self {
            case .default: return DSColors.surface
            case .info, .warning, .success: return DSColors.surfaceVariant
            }
        }
        
        var accentColor: Color? {
            switch self {
            case .default: return nil
            case .info: return DSColors.primary
            case .warning: return DSColors.warning
            case .success: return DSColors.success
            }
        }
    }
    
    init(
        variant: CardVariant = .default,
        title: String? = nil,
        subtitle: String? = nil,
        trailing: AnyView? = nil,
        actions: AnyView? = nil,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.variant = variant
        self.title = title
        self.subtitle = subtitle
        self.trailing = trailing
        self.actions = actions
        self.content = content
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: DSSpacing.s) {
            // Header: Title, Subtitle, Trailing
            if title != nil || subtitle != nil || trailing != nil {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 4) {
                        if let title = title {
                            DSText(title, style: .headlineMedium, color: DSColors.onSurface)
                        }
                        if let subtitle = subtitle {
                            DSText(subtitle, style: .bodyMedium, color: DSColors.onSurfaceSecondary)
                        }
                    }
                    Spacer()
                    if let trailing = trailing {
                        trailing
                    }
                }
            }
            
            // Content
            content()
            
            // Actions
            if let actions = actions {
                actions
            }
        }
        .padding(DSSpacing.m)
        .background(variant.backgroundColor)
        .cornerRadius(16)
        .overlay(
            Group {
                if let accentColor = variant.accentColor {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(accentColor, lineWidth: 2)
                }
            }
        )
        .shadow(color: Color.black.opacity(0.15), radius: 8, x: 0, y: 4)
    }
}

// Convenience initializers
extension DSCard where Content == EmptyView {
    init(
        variant: CardVariant = .default,
        title: String? = nil,
        subtitle: String? = nil,
        trailing: AnyView? = nil,
        actions: AnyView? = nil
    ) {
        self.variant = variant
        self.title = title
        self.subtitle = subtitle
        self.trailing = trailing
        self.actions = actions
        self.content = { EmptyView() }
    }
}

#Preview {
    ScrollView {
        VStack(spacing: 16) {
            DSCard(variant: .default, title: "Default Card", subtitle: "This is a default card") {
                DSText("Card content goes here", style: .bodyMedium)
            }
            
            DSCard(variant: .info, title: "Info Card", subtitle: "This is an info card") {
                DSText("Information content", style: .bodyMedium)
            }
            
            DSCard(variant: .warning, title: "Warning Card", subtitle: "This is a warning card") {
                DSText("Warning content", style: .bodyMedium)
            }
            
            DSCard(variant: .success, title: "Success Card", subtitle: "This is a success card") {
                DSText("Success content", style: .bodyMedium)
            }
        }
        .padding()
    }
    .background(DSColors.background)
    .preferredColorScheme(.dark)
}



