import Foundation

/// A lightweight anime model returned in list and search responses.
public struct Anime: Codable, Identifiable, Hashable {
    public let id: Int
    /// Romanized title.
    public let name: String
    /// Russian localization of the title.
    public let russian: String?
    public let english: [String]?
    public let japanese: [String]?
    public let kind: AnimeKind?
    public let rating: AnimeRating?
    /// Score as a decimal string (e.g. `"8.78"`).
    public let score: String?
    public let status: AnimeStatus?
    /// Total number of episodes (0 if unknown).
    public let episodes: Int
    /// Number of episodes that have aired so far.
    public let episodesAired: Int
    /// Episode duration in minutes.
    public let duration: Int?
    /// Premiere date string in `YYYY-MM-DD` format.
    public let airedOn: String?
    /// Release/completion date string in `YYYY-MM-DD` format.
    public let releasedOn: String?
    /// Relative URL path on shikimori.one (e.g. `"/animes/1"`).
    public let url: String
    public let season: String?
    public let image: AnimeImage

    enum CodingKeys: String, CodingKey {
        case id, name, russian, english, japanese
        case kind, rating, score, status
        case episodes
        case episodesAired  = "episodes_aired"
        case duration
        case airedOn        = "aired_on"
        case releasedOn     = "released_on"
        case url, season, image
    }

    public init(
        id: Int,
        name: String,
        russian: String? = nil,
        english: [String]? = nil,
        japanese: [String]? = nil,
        kind: AnimeKind? = nil,
        rating: AnimeRating? = nil,
        score: String? = nil,
        status: AnimeStatus? = nil,
        episodes: Int = 0,
        episodesAired: Int = 0,
        duration: Int? = nil,
        airedOn: String? = nil,
        releasedOn: String? = nil,
        url: String,
        season: String? = nil,
        image: AnimeImage
    ) {
        self.id            = id
        self.name          = name
        self.russian       = russian
        self.english       = english
        self.japanese      = japanese
        self.kind          = kind
        self.rating        = rating
        self.score         = score
        self.status        = status
        self.episodes      = episodes
        self.episodesAired = episodesAired
        self.duration      = duration
        self.airedOn       = airedOn
        self.releasedOn    = releasedOn
        self.url           = url
        self.season        = season
        self.image         = image
    }
}

// MARK: - AnimeImage

/// Poster image paths returned by the REST API.
///
/// All paths are relative — prepend the base URL (e.g. `https://shikimori.one`) or use ``fullURL(for:size:)``.
public struct AnimeImage: Codable, Hashable {
    public let original: String
    public let preview: String
    public let x96: String
    public let x48: String

    public init(original: String, preview: String, x96: String, x48: String) {
        self.original = original
        self.preview  = preview
        self.x96      = x96
        self.x48      = x48
    }

    /// Returns an absolute image URL for the requested size.
    ///
    /// - Parameters:
    ///   - baseURL: Scheme + host of the Shikimori instance. Defaults to `https://shikimori.one`.
    ///   - size: Desired image size. Defaults to `.original`.
    public func fullURL(for baseURL: String = "https://shikimori.one", size: ImageSize = .original) -> String {
        let path: String = switch size {
        case .original: original
        case .preview:  preview
        case .x96:      x96
        case .x48:      x48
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
