//
//  DesignTokensUsageExample.swift
//  HQ
//
//  Example file showing how to use Design Tokens via Environment
//  This file is for reference only and can be deleted
//

import SwiftUI

// MARK: - Example 1: Using withDesignTokens() modifier
struct ExampleView1: View {
    var body: some View {
        VStack {
            Text("Hello")
                .foregroundColor(DSColors.primary)
        }
        .withDesignTokens() // Inject tokens into environment
    }
}

// MARK: - Example 2: Accessing tokens via @Environment
struct ExampleView2: View {
    @Environment(\.designTokens) var tokens
    
    var body: some View {
        VStack {
            Text("Hello")
                .foregroundColor(tokens.colors.primary)
                .font(tokens.typography.headlineMedium.font)
                .padding(tokens.spacing.m)
        }
    }
}

// MARK: - Example 3: Using @DesignTokenValue property wrapper
struct ExampleView3: View {
    @DesignTokenValue(\.colors) var colors: DSColors.Type
    @DesignTokenValue(\.spacing) var spacing: DSSpacing.Type
    
    var body: some View {
        VStack {
            Text("Hello")
                .foregroundColor(colors.primary)
                .padding(spacing.m)
        }
    }
}

// MARK: - Example 4: Complete usage in a view hierarchy
struct ExampleView4: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: DSSpacing.l) {
                    // Use tokens directly (static access)
                    DSText("Title", style: .headlineLarge)
                    
                    // Or access via environment
                    ExampleContentView()
                }
                .padding(DSSpacing.m)
            }
            .background(DSColors.background)
        }
        .withDesignTokens() // Apply to entire hierarchy
        .preferredColorScheme(.dark)
    }
}

struct ExampleContentView: View {
    @Environment(\.designTokens) var tokens
    
    var body: some View {
        VStack(spacing: tokens.spacing.s) {
            Text("Content")
                .foregroundColor(tokens.colors.onSurface)
        }
    }
}

// MARK: - Previews

#Preview("ExampleView1") {
    ExampleView1()
        .withDesignTokens()
        .preferredColorScheme(.dark)
}

#Preview("ExampleView2") {
    ExampleView2()
        .withDesignTokens()
        .preferredColorScheme(.dark)
}

#Preview("ExampleView3") {
    ExampleView3()
        .withDesignTokens()
        .preferredColorScheme(.dark)
}

#Preview("ExampleView4") {
    ExampleView4()
}



