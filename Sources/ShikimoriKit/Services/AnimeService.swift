import Foundation

/// Order type for anime list
public enum OrderType: String {
    case id
    case ranked
    case kind
    case popularity
    case name
    case airedOn = "aired_on"
    case episodes
    case status
    case random
}

/// Service for working with anime
public actor AnimeService {
    private let networkManager: NetworkManager

    init(networkManager: NetworkManager) {
        self.networkManager = networkManager
    }

    /// Get list of anime
    /// - Parameters:
    ///   - page: Page number (default: 1)
    ///   - limit: Items per page (max: 50, default: 20)
    ///   - order: Sort order (default: .ranked)
    ///   - kind: Anime type filter
    ///   - status: Anime status filter
    ///   - season: Season filter (e.g., "summer_2017", "2016", "2014_2016", "199x")
    ///   - score: Minimum score (1-9)
    ///   - genre: Genre IDs (comma-separated)
    ///   - studio: Studio IDs (comma-separated)
    ///   - search: Search query
    /// - Returns: Array of anime
    public func getAnimes(
        page: Int = 1,
        limit: Int = 20,
        order: OrderType = .ranked,
        kind: AnimeKind? = nil,
        status: AnimeStatus? = nil,
        season: String? = nil,
        score: Int? = nil,
        genre: String? = nil,
        studio: String? = nil,
        search: String? = nil
    ) async throws -> [Anime] {
        var parameters: [String: String] = ["order": order.rawValue]

        if let kind = kind {
            parameters["kind"] = kind.rawValue
        }
        if let status = status {
            parameters["status"] = status.rawValue
        }
        if let season = season {
            parameters["season"] = season
        }
        if let score = score {
            parameters["score"] = String(score)
        }
        if let genre = genre {
            parameters["genre"] = genre
        }
        if let studio = studio {
            parameters["studio"] = studio
        }
        if let search = search {
            parameters["search"] = search
        }

        let endpoint = AnimeEndpoint.list(page: page, limit: min(limit, 50), parameters: parameters)
        return try await networkManager.requestArray(endpoint)
    }

    /// Get detailed anime information
    /// - Parameter id: Anime ID
    /// - Returns: Detailed anime
    public func getAnime(id: Int) async throws -> AnimeDetailed {
        let endpoint = AnimeEndpoint.detail(id: id)
        return try await networkManager.request(endpoint)
    }

    /// Get character roles in anime
    /// - Parameter animeId: Anime ID
    /// - Returns: Array of character roles
    public func getRoles(animeId: Int) async throws -> [CharacterRole] {
        let endpoint = AnimeEndpoint.roles(animeId: animeId)
        return try await networkManager.requestArray(endpoint)
    }

    /// Get similar anime
    /// - Parameter animeId: Anime ID
    /// - Returns: Array of similar anime
    public func getSimilar(animeId: Int) async throws -> [Anime] {
        let endpoint = AnimeEndpoint.similar(animeId: animeId)
        return try await networkManager.requestArray(endpoint)
    }

    /// Get related anime
    /// - Parameter animeId: Anime ID
    /// - Returns: Array of related items
    public func getRelated(animeId: Int) async throws -> [Related] {
        let endpoint = AnimeEndpoint.related(animeId: animeId)
        return try await networkManager.requestArray(endpoint)
    }

    /// Get anime franchise
    /// - Parameter animeId: Anime ID
    /// - Returns: Franchise information
    public func getFranchise(animeId: Int) async throws -> Franchise {
        let endpoint = AnimeEndpoint.franchise(animeId: animeId)
        return try await networkManager.request(endpoint)
    }

    /// Get external links for anime
    /// - Parameter animeId: Anime ID
    /// - Returns: Array of external links
    public func getExternalLinks(animeId: Int) async throws -> [ExternalLink] {
        let endpoint = AnimeEndpoint.externalLinks(animeId: animeId)
        return try await networkManager.requestArray(endpoint)
    }

    /// Get screenshots for anime
    /// - Parameter animeId: Anime ID
    /// - Returns: Array of screenshots
    public func getScreenshots(animeId: Int) async throws -> [Screenshot] {
        let endpoint = AnimeEndpoint.screenshots(animeId: animeId)
        return try await networkManager.requestArray(endpoint)
    }
}
