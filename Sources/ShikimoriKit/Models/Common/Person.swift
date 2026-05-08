import Foundation

/// Person model (voice actor, staff, etc.)
public struct Person: Codable, Identifiable, Hashable {
    public let id: Int
    public let name: String
    public let russian: String?
    public let image: PersonImage?
    public let url: String?

    public init(
        id: Int,
        name: String,
        russian: String?,
        image: PersonImage?,
        url: String?
    ) {
        self.id = id
        self.name = name
        self.russian = russian
        self.image = image
        self.url = url
    }
}

/// Person image
public struct PersonImage: Codable, Hashable {
    public let original: String
    public let preview: String
    public let x96: String
    public let x48: String

    public init(original: String, preview: String, x96: String, x48: String) {
        self.original = original
        self.preview = preview
        self.x96 = x96
        self.x48 = x48
    }

    /// Get full URL for image size
    public func fullURL(for baseURL: String = "https://shikimori.one", size: ImageSize = .original) -> String {
        let path = switch size {
        case .original: original
        case .preview: preview
        case .x96: x96
        case .x48: x48
        }
        return baseURL + path
    }

    public enum ImageSize {
        case original
        case preview
        case x96
        case x48
    }
}
