import Foundation

/// Anime where character appears
public struct CharacterAnime: Codable, Hashable {
    public let id: Int
    public let name: String
    public let russian: String?
    public let image: AnimeImage
    public let url: String
    public let kind: AnimeKind?
    public let score: String?
    public let status: AnimeStatus?
    public let episodes: Int
    public let episodesAired: Int
    public let airedOn: String?
    public let releasedOn: String?
    public let roles: [String]
    public let role: String

    enum CodingKeys: String, CodingKey {
        case id, name, russian, image, url, kind, score, status, episodes
        case episodesAired = "episodes_aired"
        case airedOn = "aired_on"
        case releasedOn = "released_on"
        case roles, role
    }

    public init(
        id: Int,
        name: String,
        russian: String?,
        image: AnimeImage,
        url: String,
        kind: AnimeKind?,
        score: String?,
        status: AnimeStatus?,
        episodes: Int,
        episodesAired: Int,
        airedOn: String?,
        releasedOn: String?,
        roles: [String],
        role: String
    ) {
        self.id = id
        self.name = name
        self.russian = russian
        self.image = image
        self.url = url
        self.kind = kind
        self.score = score
        self.status = status
        self.episodes = episodes
        self.episodesAired = episodesAired
        self.airedOn = airedOn
        self.releasedOn = releasedOn
        self.roles = roles
        self.role = role
    }
}

/// Manga where character appears
public struct CharacterManga: Codable, Hashable {
    public let id: Int
    public let name: String
    public let russian: String?
    public let image: MangaImage
    public let url: String
    public let kind: String?
    public let score: String?
    public let status: String?
    public let volumes: Int
    public let chapters: Int
    public let airedOn: String?
    public let releasedOn: String?
    public let roles: [String]
    public let role: String

    enum CodingKeys: String, CodingKey {
        case id, name, russian, image, url, kind, score, status, volumes, chapters
        case airedOn = "aired_on"
        case releasedOn = "released_on"
        case roles, role
    }

    public init(
        id: Int,
        name: String,
        russian: String?,
        image: MangaImage,
        url: String,
        kind: String?,
        score: String?,
        status: String?,
        volumes: Int,
        chapters: Int,
        airedOn: String?,
        releasedOn: String?,
        roles: [String],
        role: String
    ) {
        self.id = id
        self.name = name
        self.russian = russian
        self.image = image
        self.url = url
        self.kind = kind
        self.score = score
        self.status = status
        self.volumes = volumes
        self.chapters = chapters
        self.airedOn = airedOn
        self.releasedOn = releasedOn
        self.roles = roles
        self.role = role
    }
}
