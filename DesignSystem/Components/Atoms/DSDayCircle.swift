//
//  DSDayCircle.swift
//  HQ
//
//  Design System Day Circle Atom
//

import SwiftUI

struct DSDayCircle: View {
    let label: String
    let isActive: Bool
    let diameter: CGFloat
    
    init(label: String, isActive: Bool, diameter: CGFloat = 26) {
        self.label = label
        self.isActive = isActive
        self.diameter = diameter
    }
    
    var body: some View {
        VStack(spacing: DSSpacing.xxs) {
            ZStack {
                Circle()
                    .strokeBorder(DSColors.onSurfaceSecondary.opacity(0.25), lineWidth: 1.25)
                    .background(
                        Circle()
                            .fill(isActive ? DSColors.warning.opacity(0.28) : Color.clear)
                    )
                    .frame(width: diameter, height: diameter)
                    .shadow(
                        color: isActive ? DSColors.warning.opacity(0.22) : .clear,
                        radius: 3,
                        x: 0,
                        y: 1
                    )
                
                if isActive {
                    Image(systemName: "bolt.fill")
                        .foregroundColor(DSColors.warning)
                        .font(.system(size: 12.5, weight: .bold))
                }
            }
            
            DSText(
                label,
                style: .labelSmall,
                color: isActive ? DSColors.onSurface : DSColors.onSurfaceSecondary.opacity(0.45)
            )
        }
    }
}

#Preview {
    HStack(spacing: DSSpacing.xs) {
        DSDayCircle(label: "L", isActive: true)
        DSDayCircle(label: "M", isActive: true)
        DSDayCircle(label: "X", isActive: false)
        DSDayCircle(label: "J", isActive: false)
    }
    .padding()
    .background(DSColors.background)
    .preferredColorScheme(.dark)
}



