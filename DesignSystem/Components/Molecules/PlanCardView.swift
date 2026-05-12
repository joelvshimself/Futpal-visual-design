//
//  PlanCardView.swift
//  HQ
//
//  Created as Design System component for subscription plans.
//

import SwiftUI

struct PlanCardView: View {
    let plan: SubscriptionPlan
    let isSelected: Bool
    var dynamicPrice: String? = nil

    var body: some View {
        DSCard(
            variant: .default,
            title: plan.displayName,
            subtitle: displayPrice,
            trailing: AnyView(trailingView)
        ) {
            VStack(alignment: .leading, spacing: DSSpacing.xs) {
                DSText(plan.marketingLabel, style: .labelMedium, color: DSColors.secondary)

                ForEach(plan.highlights.prefix(3), id: \.self) { item in
                    HStack(alignment: .top, spacing: DSSpacing.xs) {
                        Circle()
                            .fill(plan.accentColor)
                            .frame(width: 6, height: 6)
                        DSText(item, style: .bodySmall, color: DSColors.onSurfaceSecondary)
                    }
                }
            }
        }
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(isSelected ? plan.accentColor : Color.clear, lineWidth: isSelected ? 2 : 0)
        )
    }

    private var displayPrice: String {
        dynamicPrice ?? plan.priceText
    }

    private var trailingView: some View {
        Group {
            if plan.isFree {
                DSText("Incluido", style: .labelSmall, color: DSColors.onSurfaceSecondary)
            } else {
                DSText(plan.tierLabel, style: .labelSmall, color: plan.accentColor)
            }
        }
    }
}

#Preview {
    VStack(spacing: DSSpacing.m) {
        PlanCardView(plan: .fanCasual, isSelected: true)
        PlanCardView(plan: .fanCompetitivo, isSelected: false)
    }
    .padding()
    .background(DSColors.background)
    .environmentObject(SessionAnalytics())
}
