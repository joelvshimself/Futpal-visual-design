//
//  DSTypography.swift
//  HQ
//
//  Design System Typography
//

import SwiftUI

enum DSTypography {
    // MARK: - Displays
    case displayLarge
    case displayMedium
    case displaySmall
    
    // MARK: - Headlines
    case headlineLarge
    case headlineMedium
    case headlineSmall
    
    // MARK: - Body
    case bodyLarge
    case bodyMedium
    case bodySmall
    
    // MARK: - Labels
    case labelLarge
    case labelMedium
    case labelSmall
    
    var font: Font {
        switch self {
        // Displays
        case .displayLarge:
            return .system(size: 57, weight: .bold, design: .default)
        case .displayMedium:
            return .system(size: 45, weight: .semibold, design: .default)
        case .displaySmall:
            return .system(size: 36, weight: .semibold, design: .default)
        
        // Headlines
        case .headlineLarge:
            return .system(size: 32, weight: .semibold, design: .default)
        case .headlineMedium:
            return .system(size: 28, weight: .semibold, design: .default)
        case .headlineSmall:
            return .system(size: 24, weight: .bold, design: .default)
        
        // Body
        case .bodyLarge:
            return .system(size: 16, weight: .regular, design: .default)
        case .bodyMedium:
            return .system(size: 14, weight: .regular, design: .default)
        case .bodySmall:
            return .system(size: 12, weight: .regular, design: .default)
        
        // Labels
        case .labelLarge:
            return .system(size: 14, weight: .medium, design: .default)
        case .labelMedium:
            return .system(size: 12, weight: .medium, design: .default)
        case .labelSmall:
            return .system(size: 11, weight: .semibold, design: .default)
        }
    }
}



