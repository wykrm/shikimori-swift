import Foundation

/// Related anime/manga
public struct Related: Codable, Hashable {
    public let relation: String
    public let relationRussian: String
    public let anime: Anime?
    public let manga: Manga?

    enum CodingKeys: String, CodingKey {
        case relation
        case relationRussian = "relation_russian"
        case anime, manga
    }

    public init(
        relation: String,
        relationRussian: String,
        anime: Anime? = nil,
        manga: Manga? = nil
    ) {
        self.relation = relation
        self.relationRussian = relationRussian
        self.anime = anime
        self.manga = manga
    }
}

/// Basic manga model (for related content)
public struct Manga: Codable, Hashable {
    public let id: Int
    public let name: String
    public let russian: String?
    public let image: MangaImage
    public let url: String
    public let kind: String?
    public let score: String?
    public let status: String?

    public init(
        id: Int,
        name: String,
        russian: String?,
        image: MangaImage,
        url: String,
        kind: String?,
        score: String?,
        status: String?
    ) {
        self.id = id
        self.name = name
        self.russian = russian
        self.image = image
        self.url = url
        self.kind = kind
        self.score = score
        self.status = status
    }
}

/// Manga image
public struct MangaImage: Codable, Hashable {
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
}
