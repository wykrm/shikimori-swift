import Foundation

/// Screenshot model
public struct Screenshot: Codable, Hashable {
    public let original: String
    public let preview: String

    public init(original: String, preview: String) {
        self.original = original
        self.preview = preview
    }

    /// Get full URL for screenshot
    public func fullURL(for baseURL: String = "https://shikimori.one", size: ScreenshotSize = .original) -> String {
        let path = switch size {
        case .original: original
        case .preview: preview
        }
        return baseURL + path
    }

    public enum ScreenshotSize {
        case original
        case preview
    }
}
