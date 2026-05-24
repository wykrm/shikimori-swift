import Foundation

/// Detailed anime model with full information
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
    public let broadcast: Broadcast?
    public let image: AnimeImage
    public let description: String?
    public let descriptionHtml: String?
    public let descriptionSource: String?
    public let franchise: String?
    public let nextEpisodeAt: String?
    public let genres: [Genre]?
    public let studios: [Studio]?
    public let videos: [Video]?
    public let screenshots: [Screenshot]?
    public let ratesScoresStats: [ScoreStat]?
    public let ratesStatusesStats: [StatusStat]?

    enum CodingKeys: String, CodingKey {
        case id, name, russian, english, japanese, synonyms
        case kind, rating, score, status, episodes
        case episodesAired = "episodes_aired"
        case duration
        case airedOn = "aired_on"
        case releasedOn = "released_on"
        case url, season, broadcast, image
        case description
        case descriptionHtml = "description_html"
        case descriptionSource = "description_source"
        case franchise
        case nextEpisodeAt = "next_episode_at"
        case genres, studios, videos, screenshots
        case ratesScoresStats = "rates_scores_stats"
        case ratesStatusesStats = "rates_statuses_stats"
    }
}

/// Broadcast information
public struct Broadcast: Codable, Hashable {
    public let time: String?
    public let timezone: String?
    public let weekday: String?

    public init(time: String?, timezone: String?, weekday: String?) {
        self.time = time
        self.timezone = timezone
        self.weekday = weekday
    }
}

/// Score statistics
public struct ScoreStat: Codable, Hashable {
    public let name: Int
    public let value: Int

    public init(name: Int, value: Int) {
        self.name = name
        self.value = value
    }
}

/// Status statistics
public struct StatusStat: Codable, Hashable {
    public let name: String
    public let value: Int

    public init(name: String, value: Int) {
        self.name = name
        self.value = value
    }
}
