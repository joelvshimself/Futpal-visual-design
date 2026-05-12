//
//  DSInput.swift
//  HQ
//
//  Design System Input Component
//

import SwiftUI

struct DSInput: View {
    let label: String
    @Binding var text: String
    let placeholder: String
    let helperText: String?
    let errorText: String?
    let leadingIcon: String?
    let isSecure: Bool
    
    @FocusState private var isFocused: Bool
    
    enum InputState {
        case normal
        case focused
        case error
    }
    
    private var state: InputState {
        if errorText != nil && !errorText!.isEmpty {
            return .error
        } else if isFocused {
            return .focused
        } else {
            return .normal
        }
    }
    
    private var borderColor: Color {
        switch state {
        case .normal: return DSColors.surfaceVariant
        case .focused: return DSColors.primary
        case .error: return DSColors.error
        }
    }
    
    init(
        label: String,
        text: Binding<String>,
        placeholder: String = "",
        helperText: String? = nil,
        errorText: String? = nil,
        leadingIcon: String? = nil,
        isSecure: Bool = false
    ) {
        self.label = label
        self._text = text
        self.placeholder = placeholder
        self.helperText = helperText
        self.errorText = errorText
        self.leadingIcon = leadingIcon
        self.isSecure = isSecure
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: DSSpacing.xs) {
            // Label
            DSText(label, style: .labelMedium, color: DSColors.onSurface)
            
            // Input Field
            ZStack(alignment: .leading) {
                HStack(spacing: DSSpacing.xs) {
                    if let icon = leadingIcon {
                        DSIcon(icon, size: .medium, color: DSColors.onSurfaceSecondary)
                    }
                    
                    if isSecure {
                        SecureField("", text: $text)
                            .font(DSTypography.bodyMedium.font)
                            .foregroundColor(DSColors.onSurface)
                            .focused($isFocused)
                    } else {
                        TextField("", text: $text)
                            .font(DSTypography.bodyMedium.font)
                            .foregroundColor(DSColors.onSurface)
                            .focused($isFocused)
                    }
                }
                .padding(.horizontal, DSSpacing.m)
                .padding(.vertical, DSSpacing.s)
                
                // Placeholder overlay cuando el campo está vacío
                if text.isEmpty && !placeholder.isEmpty {
                    HStack(spacing: DSSpacing.xs) {
                        if let icon = leadingIcon {
                            DSIcon(icon, size: .medium, color: DSColors.onSurfaceSecondary.opacity(0.5))
                        }
                        DSText(placeholder, style: .bodyMedium, color: DSColors.onSurfaceSecondary)
                    }
                    .padding(.horizontal, DSSpacing.m)
                    .padding(.vertical, DSSpacing.s)
                    .allowsHitTesting(false)
                }
            }
            .background(DSColors.surface)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(borderColor, lineWidth: state == .normal ? 1 : 2)
            )
            .cornerRadius(12)
            
            // Helper/Error Text
            if let errorText = errorText, !errorText.isEmpty {
                DSText(errorText, style: .bodySmall, color: DSColors.error)
            } else if let helperText = helperText {
                DSText(helperText, style: .bodySmall, color: DSColors.onSurfaceSecondary)
            }
        }
    }
}

#Preview {
    VStack(spacing: 24) {
        DSInput(
            label: "Email",
            text: .constant(""),
            placeholder: "Enter your email",
            helperText: "We'll never share your email"
        )
        
        DSInput(
            label: "Password",
            text: .constant(""),
            placeholder: "Enter password",
            leadingIcon: "lock.fill",
            isSecure: true
        )
        
        DSInput(
            label: "Email",
            text: .constant("invalid@"),
            placeholder: "Enter your email",
            errorText: "Invalid email format"
        )
    }
    .padding()
    .background(DSColors.background)
    .preferredColorScheme(.dark)
}
