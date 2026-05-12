//
//  DSText.swift
//  HQ
//
//  Design System Text Component
//

import SwiftUI

struct DSText: View {
    let text: String
    let style: DSTypography
    let color: Color
    
    init(_ text: String, style: DSTypography, color: Color = DSColors.onSurface) {
        self.text = text
        self.style = style
        self.color = color
    }
    
    var body: some View {
        Text(text)
            .font(style.font)
            .foregroundColor(color)
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 16) {
        DSText("Display Large", style: .displayLarge)
        DSText("Display Medium", style: .displayMedium)
        DSText("Display Small", style: .displaySmall)
        DSText("Headline Large", style: .headlineLarge)
        DSText("Headline Medium", style: .headlineMedium)
        DSText("Headline Small", style: .headlineSmall)
        DSText("Body Large", style: .bodyLarge)
        DSText("Body Medium", style: .bodyMedium)
        DSText("Body Small", style: .bodySmall)
        DSText("Label Large", style: .labelLarge)
        DSText("Label Medium", style: .labelMedium)
        DSText("Label Small", style: .labelSmall)
    }
    .padding()
    .background(DSColors.background)
    .preferredColorScheme(.dark)
}



