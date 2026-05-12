//
//  DSImageRenderer.swift
//  HQ
//
//  SwiftUI -> UIImage/PNG renderer for shareable assets.
//

import SwiftUI

#if canImport(UIKit)
import UIKit

enum DSImageRenderError: LocalizedError {
    case uiImageUnavailable
    case pngEncodingFailed
    case writeFailed

    var errorDescription: String? {
        switch self {
        case .uiImageUnavailable:
            return "No se pudo generar la imagen."
        case .pngEncodingFailed:
            return "No se pudo codificar la imagen."
        case .writeFailed:
            return "No se pudo guardar la imagen temporal."
        }
    }
}

@MainActor
struct DSImageRenderer {
    /// Renders a SwiftUI view to a UIImage.
    /// - Parameters:
    ///   - view: SwiftUI view.
    ///   - pixelSize: Target size in pixels. We render with `scale=1` so points==pixels.
    ///   - scale: Renderer scale. Default `1` to make points==pixels.
    ///   - isOpaque: Use `true` if the view has a solid background.
    static func uiImage<V: View>(
        from view: V,
        pixelSize: CGSize,
        scale: CGFloat = 1.0,
        isOpaque: Bool = true
    ) throws -> UIImage {
        let framed = view
            .frame(width: pixelSize.width, height: pixelSize.height)
            .preferredColorScheme(.dark)

        let renderer = ImageRenderer(content: framed)
        renderer.proposedSize = ProposedViewSize(pixelSize)
        renderer.scale = scale
        renderer.isOpaque = isOpaque

        guard let image = renderer.uiImage else {
            throw DSImageRenderError.uiImageUnavailable
        }
        return image
    }

    /// Renders a SwiftUI view to a temporary PNG file and returns its URL.
    static func pngURL<V: View>(
        from view: V,
        pixelSize: CGSize,
        fileName: String
    ) throws -> URL {
        let image = try uiImage(from: view, pixelSize: pixelSize, scale: 1.0, isOpaque: true)
        guard let data = image.pngData() else {
            throw DSImageRenderError.pngEncodingFailed
        }

        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent(fileName)
            .appendingPathExtension("png")

        do {
            try data.write(to: url, options: [.atomic])
            return url
        } catch {
            throw DSImageRenderError.writeFailed
        }
    }
}
#endif
