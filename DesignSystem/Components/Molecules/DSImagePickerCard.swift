//
//  DSImagePickerCard.swift
//  HQ
//
//  Design System Image Picker Component
//

import SwiftUI
import PhotosUI
#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

struct DSImagePickerCard: View {
    let currentImageUrl: String?
    @Binding var selectedImageData: Data?

    @State private var selectedPhotoItem: PhotosPickerItem?
    @State private var previewImage: Image?

    private var hasPreviewImage: Bool {
        previewImage != nil
    }

    init(currentImageUrl: String?, selectedImageData: Binding<Data?>) {
        self.currentImageUrl = currentImageUrl
        self._selectedImageData = selectedImageData
    }

    nonisolated private var displayImageUrl: String? {
        guard let urlString = currentImageUrl, !urlString.isEmpty else {
            print("[DSImagePickerCard] No currentImageUrl provided")
            return nil
        }
        let baseUrl = Secrets.getAPIBASEURL()
        // Remove trailing slash from base URL if present
        let cleanBaseUrl = baseUrl.hasSuffix("/") ? String(baseUrl.dropLast()) : baseUrl
        // Ensure image URL starts with single slash
        let cleanImageUrl = urlString.hasPrefix("/") ? urlString : "/\(urlString)"
        // Construct final URL - this should prevent double slashes
        let finalUrl = "\(cleanBaseUrl)\(cleanImageUrl)"
        // Remove any double slashes that might occur after protocol (https://)
        let correctedUrl = finalUrl.replacingOccurrences(of: ":///", with: "://")
        print("[DSImagePickerCard] Constructed image URL: \(correctedUrl)")
        return correctedUrl
    }

    @ViewBuilder
    private var imagePickerContent: some View {
        ImagePickerContent(
            previewImage: previewImage,
            displayImageUrl: displayImageUrl
        )
    }

    @ViewBuilder
    private var imageContent: some View {
        // Preview of selected image (takes priority)
        if let preview = previewImage {
            preview
                .resizable()
                .scaledToFill()
                .frame(height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        // Current image from URL
        else if let imageUrlString = displayImageUrl, let imageUrl = URL(string: imageUrlString) {
            AsyncImage(url: imageUrl) { phase in
                switch phase {
                case .empty:
                    placeholderContent
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                case .failure:
                    placeholderContent
                @unknown default:
                    placeholderContent
                }
            }
            .frame(height: 200)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        // Placeholder
        else {
            placeholderContent
        }
    }

    @ViewBuilder
    private var placeholderContent: some View {
        VStack(spacing: DSSpacing.s) {
            DSIcon("photo.on.rectangle.angled", size: .large, color: DSColors.onSurfaceSecondary.opacity(0.5))
            DSText("Sin imagen", style: .bodySmall, color: DSColors.onSurfaceSecondary)
        }
        .frame(height: 200)
        .frame(maxWidth: .infinity)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: DSSpacing.s) {
            DSText("Imagen de la quiniela", style: .labelMedium, color: DSColors.onSurface)

            PhotosPicker(selection: $selectedPhotoItem, matching: .images, photoLibrary: .shared()) {
                ImagePickerContent(
                    previewImage: previewImage,
                    displayImageUrl: displayImageUrl
                )
                .frame(height: 200)
                .frame(maxWidth: .infinity)
                .background(DSColors.surfaceVariant)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(DSColors.surfaceVariant, lineWidth: 1)
                )
                .contentShape(Rectangle())
            }
            .buttonStyle(PlainButtonStyle())
            .onChange(of: selectedPhotoItem) { _, newItem in
                Task { @MainActor in
                    guard let newItem = newItem else { return }
                    if let data = try? await newItem.loadTransferable(type: Data.self) {
                        self.selectedImageData = data
                        #if canImport(UIKit)
                        if let ui = UIImage(data: data) {
                            self.previewImage = Image(uiImage: ui)
                        } else {
                            self.previewImage = nil
                        }
                        #elseif canImport(AppKit)
                        if let ns = NSImage(data: data) {
                            self.previewImage = Image(nsImage: ns)
                        } else {
                            self.previewImage = nil
                        }
                        #else
                        self.previewImage = nil
                        #endif
                    }
                }
            }
        }
    }
}

private struct ImagePickerContent: View {
    let previewImage: Image?
    let displayImageUrl: String?

    var body: some View {
        ZStack {
            // Preview of selected image (takes priority)
            if let preview = previewImage {
                preview
                    .resizable()
                    .scaledToFill()
                    .frame(height: 200)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            // Current image from URL
            else if let imageUrlString = displayImageUrl, let imageUrl = URL(string: imageUrlString) {
                AsyncImage(url: imageUrl) { phase in
                    switch phase {
                    case .empty:
                        placeholderView
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                            .onAppear {
                                print("[DSImagePickerCard] Successfully loaded image from \(imageUrlString)")
                            }
                    case .failure(let error):
                        placeholderView
                            .onAppear {
                                print("[DSImagePickerCard] Failed to load image from \(imageUrlString): \(error.localizedDescription)")
                            }
                    @unknown default:
                        placeholderView
                    }
                }
                .frame(height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            } else {
                placeholderView
            }
        }
    }

    private var placeholderView: some View {
        VStack(spacing: DSSpacing.s) {
            DSIcon("photo.on.rectangle.angled", size: .large, color: DSColors.onSurfaceSecondary.opacity(0.5))
            DSText("Sin imagen", style: .bodySmall, color: DSColors.onSurfaceSecondary)
        }
        .frame(height: 200)
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    VStack(spacing: 24) {
        DSImagePickerCard(
            currentImageUrl: nil,
            selectedImageData: .constant(nil)
        )

        DSImagePickerCard(
            currentImageUrl: "https://example.com/image.jpg",
            selectedImageData: .constant(nil)
        )
    }
    .padding()
    .background(DSColors.background)
    .preferredColorScheme(.dark)
}
