//
//  DSIcon.swift
//  HQ
//
//  Design System Icon Component
//

import SwiftUI

enum DSIconSize {
    case small
    case medium
    case large
    
    var value: CGFloat {
        switch self {
        case .small: return 16
        case .medium: return 24
        case .large: return 32
        }
    }
}

struct DSIcon: View {
    let systemName: String
    let size: DSIconSize
    let color: Color
    
    init(_ systemName: String, size: DSIconSize = .medium, color: Color = DSColors.onSurfaceSecondary) {
        self.systemName = systemName
        self.size = size
        self.color = color
    }
    
    var body: some View {
        Image(systemName: systemName)
            .font(.system(size: size.value))
            .foregroundColor(color)
    }
}

#Preview {
    HStack(spacing: 24) {
        DSIcon("person.fill", size: .small)
        DSIcon("person.fill", size: .medium)
        DSIcon("person.fill", size: .large)
    }
    .padding()
    .background(DSColors.background)
    .preferredColorScheme(.dark)
}



