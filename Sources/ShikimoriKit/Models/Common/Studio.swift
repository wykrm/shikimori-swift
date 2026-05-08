import Foundation

/// Studio model
public struct Studio: Codable, Identifiable, Hashable {
    public let id: Int
    public let name: String
    public let filteredName: String?
    public let real: Bool?
    public let image: String?

    enum CodingKeys: String, CodingKey {
        case id, name
        case filteredName = "filtered_name"
        case real, image
    }

    public init(
        id: Int,
        name: String,
        filteredName: String? = nil,
        real: Bool? = nil,
        image: String? = nil
    ) {
        self.id = id
        self.name = name
        self.filteredName = filteredName
        self.real = real
        self.image = image
    }

    /// Get full image URL
    public func fullImageURL(for baseURL: String = "https://shikimori.one") -> String? {
        guard let image = image else { return nil }
        return baseURL + image
    }
}
