//
//  FeedbackSectionView.swift
//  HQ
//
//  Design System component for feedback / support entry point.
//

import SwiftUI

/// Card used to invite users to send suggestions or complaints.
/// Reusable in any screen that wants to link to a feedback flow.
struct FeedbackSectionView: View {
    let onTapFeedback: () -> Void
    let onTapFAQ: (() -> Void)?

    init(onTapFeedback: @escaping () -> Void, onTapFAQ: (() -> Void)? = nil) {
        self.onTapFeedback = onTapFeedback
        self.onTapFAQ = onTapFAQ
    }

    var body: some View {
        DSCard(variant: .default, title: "Sugerencias y quejas") {
            VStack(alignment: .leading, spacing: DSSpacing.s) {
                DSText(
                    "Cuéntanos qué te gustó, qué no y si algo falló.",
                    style: .bodySmall,
                    color: DSColors.onSurfaceSecondary
                )

                DSButton(
                    "Enviar sugerencia o queja",
                    style: .secondary,
                    icon: "bubble.left.and.exclamationmark.bubble.right",
                    trackingName: "perfil_feedback_button"
                ) {
                    onTapFeedback()
                }

                if let onTapFAQ = onTapFAQ {
                    DSButton(
                        "FAQ",
                        style: .secondary,
                        icon: "questionmark.circle",
                        trackingName: "perfil_faq_button"
                    ) {
                        onTapFAQ()
                    }
                }
            }
        }
    }
}

#Preview {
    ScrollView {
        VStack(spacing: DSSpacing.m) {
            FeedbackSectionView(
                onTapFeedback: {
                    // Preview action
                    print("Feedback tapped")
                },
                onTapFAQ: {
                    print("FAQ tapped")
                }
            )
        }
        .padding()
    }
    .background(DSColors.background)
    .preferredColorScheme(.dark)
}
