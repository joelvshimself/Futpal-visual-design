//
//  DSAvatar.swift
//  HQ
//
//  Design System Avatar Component
//

import SwiftUI

struct DSAvatar: View {
    let icon: String
    let size: CGFloat
    let imageUrl: String?

    init(icon: String = "person.fill", size: CGFloat = 80, imageUrl: String? = nil) {
        self.icon = icon
        self.size = size
        self.imageUrl = imageUrl
    }

    var body: some View {
        Group {
            if let imageUrl = imageUrl, let url = URL(string: imageUrl) {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .empty:
                        Circle()
                            .fill(DSColors.surfaceVariant)
                            .frame(width: size, height: size)
                            .overlay(
                                ProgressView()
                                    .tint(DSColors.onSurfaceSecondary)
                            )
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: size, height: size)
                            .clipShape(Circle())
                    case .failure:
                        Circle()
                            .fill(DSColors.surfaceVariant)
                            .frame(width: size, height: size)
                            .overlay(
                                DSIcon(icon, size: size > 60 ? .large : .medium, color: DSColors.onSurfaceSecondary)
                            )
                    @unknown default:
                        Circle()
                            .fill(DSColors.surfaceVariant)
                            .frame(width: size, height: size)
                            .overlay(
                                DSIcon(icon, size: size > 60 ? .large : .medium, color: DSColors.onSurfaceSecondary)
                            )
                    }
                }
            } else {
                Circle()
                    .fill(DSColors.surfaceVariant)
                    .frame(width: size, height: size)
                    .overlay(
                        DSIcon(icon, size: size > 60 ? .large : .medium, color: DSColors.onSurfaceSecondary)
                    )
            }
        }
    }
}

#Preview {
    HStack(spacing: 24) {
        DSAvatar(size: 60)
        DSAvatar(size: 80)
        DSAvatar(size: 100)
    }
    .padding()
    .background(DSColors.background)
    .preferredColorScheme(.dark)
}
