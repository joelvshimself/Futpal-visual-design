//
//  DSColors.swift
//  HQ
//
//  Design System Colors - Dark Theme Only
//  Colors are defined in Assets.xcassets
//

import SwiftUI

struct DSColors {
    // MARK: - Brand Colors
    /// Primary color - Apple Blue
    static let primary = Color("DSPrimary")
    
    /// Secondary color - Apple Orange
    static let secondary = Color("DSSecondary")
    
    /// Accent color - Custom Green
    static let accent = Color("DSAccent")
    
    // MARK: - Semantic Colors (Dark Theme)
    /// Success color - adapted for dark theme
    static let success = Color("DSSuccess")
    
    /// Warning color - adapted for dark theme
    static let warning = Color("DSWarning")
    
    /// Error color - adapted for dark theme
    static let error = Color("DSError")
    
    // MARK: - Surface Colors (Dark Theme)
    /// Background color - darkest surface
    static let background = Color("DSBackground")
    
    /// Surface color - primary container
    static let surface = Color("DSSurface")
    
    /// Surface variant - elevated container
    static let surfaceVariant = Color("DSSurfaceVariant")
    
    // MARK: - Text Colors (Dark Theme)
    /// Text on primary color
    static let onPrimary = Color("DSOnPrimary")
    
    /// Primary text on surface
    static let onSurface = Color("DSOnSurface")
    
    /// Secondary text on surface
    static let onSurfaceSecondary = Color("DSOnSurfaceSecondary")
}



