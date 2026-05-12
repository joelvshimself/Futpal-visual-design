//
//  DSSurface.swift
//  HQ
//
//  Design System Surface Base Component
//

import SwiftUI

struct DSSurface<Content: View>: View {
    let variant: SurfaceVariant
    let cornerRadius: CGFloat
    let padding: CGFloat
    let content: () -> Content
    
    enum SurfaceVariant {
        case surface
        case surfaceVariant
        
        var color: Color {
            switch self {
            case .surface: return DSColors.surface
            case .surfaceVariant: return DSColors.surfaceVariant
            }
        }
    }
    
    init(
        variant: SurfaceVariant = .surface,
        cornerRadius: CGFloat = 16,
        padding: CGFloat = DSSpacing.m,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.variant = variant
        self.cornerRadius = cornerRadius
        self.padding = padding
        self.content = content
    }
    
    var body: some View {
        content()
            .padding(padding)
            .background(variant.color)
            .cornerRadius(cornerRadius)
            .shadow(color: Color.black.opacity(0.2), radius: 8, x: 0, y: 4)
    }
}

#Preview {
    VStack(spacing: 16) {
        DSSurface(variant: .surface) {
            DSText("Surface", style: .headlineMedium)
        }
        DSSurface(variant: .surfaceVariant) {
            DSText("Surface Variant", style: .headlineMedium)
        }
    }
    .padding()
    .background(DSColors.background)
    .preferredColorScheme(.dark)
}



