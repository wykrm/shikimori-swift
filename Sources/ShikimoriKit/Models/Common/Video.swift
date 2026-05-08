import Foundation

/// Video model
public struct Video: Codable, Hashable {
    public let id: Int
    public let url: String
    public let imageUrl: String
    public let playerUrl: String
    public let name: String?
    public let kind: String
    public let hosting: String

    enum CodingKeys: String, CodingKey {
        case id, url
        case imageUrl = "image_url"
        case playerUrl = "player_url"
        case name, kind, hosting
    }

    public init(
        id: Int,
        url: String,
        imageUrl: String,
        playerUrl: String,
        name: String?,
        kind: String,
        hosting: String
    ) {
        self.id = id
        self.url = url
        self.imageUrl = imageUrl
        self.playerUrl = playerUrl
        self.name = name
        self.kind = kind
        self.hosting = hosting
    }
}
