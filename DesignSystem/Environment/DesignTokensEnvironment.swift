//
//  DesignTokensEnvironment.swift
//  HQ
//
//  Design Tokens Environment for withDesignTokens() modifier
//

import SwiftUI

/// Design Tokens container accessible via Environment
struct DesignTokens {
    /// Access to color tokens
    var colors: DSColors.Type {
        DSColors.self
    }
    
    /// Access to typography tokens
    var typography: DSTypography.Type {
        DSTypography.self
    }
    
    /// Access to spacing tokens
    var spacing: DSSpacing.Type {
        DSSpacing.self
    }
}

/// Environment key for Design Tokens
struct DesignTokensKey: EnvironmentKey {
    static let defaultValue = DesignTokens()
}

extension EnvironmentValues {
    /// Access design tokens from environment
    var designTokens: DesignTokens {
        get { self[DesignTokensKey.self] }
        set { self[DesignTokensKey.self] = newValue }
    }
}

extension View {
    /// Inject design tokens into the view hierarchy
    /// Usage: MyView().withDesignTokens()
    func withDesignTokens() -> some View {
        self.environment(\.designTokens, DesignTokens())
    }
}

/// Property wrapper for easy access to design tokens
@propertyWrapper
struct DesignTokenValue<T> {
    @Environment(\.designTokens) private var tokens
    
    let keyPath: KeyPath<DesignTokens, T>
    
    var wrappedValue: T {
        tokens[keyPath: keyPath]
    }
    
    init(_ keyPath: KeyPath<DesignTokens, T>) {
        self.keyPath = keyPath
    }
}



