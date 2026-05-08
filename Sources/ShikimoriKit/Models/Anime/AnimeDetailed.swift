import Foundation

/// Full anime model returned by the `/api/animes/:id` endpoint.
///
/// Contains all fields available from the REST API, including description,
/// genres, studios, videos, screenshots, and community score statistics.
public struct AnimeDetailed: Codable, Identifiable, Hashable {
    public let id: Int
    public let name: String
    public let russian: String?
    public let english: [String]?
    public let japanese: [String]?
    public let synonyms: [String]?
    public let kind: AnimeKind?
    public let rating: AnimeRating?
    public let score: String?
    public let status: AnimeStatus?
    public let episodes: Int
    public let episodesAired: Int
    public let duration: Int?
    public let airedOn: String?
    public let releasedOn: String?
    public let url: String
    public let season: String?
    /// Broadcast schedule for currently airing anime.
    public let broadcast: Broadcast?
    public let image: AnimeImage
    /// Plain-text description.
    public let description: String?
    /// HTML-rendered description.
    public let descriptionHtml: String?
    public let descriptionSource: String?
    /// Franchise identifier string (not the full franchise graph — use ``AnimeService/getFranchise(animeId:)`` for that).
    public let franchise: String?
    /// ISO 8601 timestamp of the next episode air date.
    public let nextEpisodeAt: String?
    public let genres: [Genre]?
    public let studios: [Studio]?
    public let videos: [Video]?
    public let screenshots: [Screenshot]?
    /// Distribution of user scores (1–10).
    public let ratesScoresStats: [ScoreStat]?
    /// Distribution of user watch statuses.
    public let ratesStatusesStats: [StatusStat]?

    enum CodingKeys: String, CodingKey {
        case id, name, russian, english, japanese, synonyms
        case kind, rating, score, status, episodes
        case episodesAired      = "episodes_aired"
        case duration
        case airedOn            = "aired_on"
        case releasedOn         = "released_on"
        case url, season, broadcast, image
        case description
        case descriptionHtml    = "description_html"
        case descriptionSource  = "description_source"
        case franchise
        case nextEpisodeAt      = "next_episode_at"
        case genres, studios, videos, screenshots
        case ratesScoresStats   = "rates_scores_stats"
        case ratesStatusesStats = "rates_statuses_stats"
    }
}

// MARK: - Supporting Types

/// Broadcast schedule for an airing anime.
public struct Broadcast: Codable, Hashable {
    /// Local time of broadcast (e.g. `"23:30"`).
    public let time: String?
    /// Timezone identifier (e.g. `"Asia/Tokyo"`).
    public let timezone: String?
    /// Day of the week in English (e.g. `"saturday"`).
    public let weekday: String?

    public init(time: String?, timezone: String?, weekday: String?) {
        self.time     = time
        self.timezone = timezone
        self.weekday  = weekday
    }
}

/// A single entry in the score distribution histogram.
public struct ScoreStat: Codable, Hashable {
    /// Score value (1–10).
    public let name: Int
    /// Number of users who gave this score.
    public let value: Int

    public init(name: Int, value: Int) {
        self.name  = name
        self.value = value
    }
}

/// A single entry in the watch-status distribution.
public struct StatusStat: Codable, Hashable {
    /// Status label (e.g. `"watching"`, `"completed"`).
    public let name: String
    /// Number of users with this status.
    public let value: Int

    public init(name: String, value: Int) {
        self.name  = name
        self.value = value
    }
}
