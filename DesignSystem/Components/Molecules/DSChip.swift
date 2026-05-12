//
//  DSChip.swift
//  HQ
//
//  Design System Chip Component
//

import SwiftUI

struct DSChip: View {
    let text: String
    let isSelected: Bool
    let action: (() -> Void)?
    
    init(_ text: String, isSelected: Bool = false, action: (() -> Void)? = nil) {
        self.text = text
        self.isSelected = isSelected
        self.action = action
    }
    
    var body: some View {
        Button(action: {
            action?()
        }) {
            DSText(text, style: .labelMedium, color: isSelected ? DSColors.onPrimary : DSColors.onSurfaceSecondary)
                .padding(.horizontal, DSSpacing.s)
                .frame(height: 34)
                .background(isSelected ? DSColors.primary : DSColors.surfaceVariant)
                .cornerRadius(17) // Pill shape
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    VStack(spacing: 16) {
        HStack(spacing: 12) {
            DSChip("Chip 1", isSelected: false)
            DSChip("Chip 2", isSelected: true)
            DSChip("Chip 3", isSelected: false)
        }
        
        HStack(spacing: 12) {
            DSChip("Estado", isSelected: true)
            DSChip("Activo", isSelected: false)
            DSChip("Inactivo", isSelected: false)
        }
    }
    .padding()
    .background(DSColors.background)
    .preferredColorScheme(.dark)
}



