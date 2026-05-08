import Foundation

/// Sorting order for anime list requests.
public enum OrderType: String {
    case id
    case ranked
    case kind
    case popularity
    case name
    case airedOn  = "aired_on"
    case episodes
    case status
    case random
}

/// Provides access to anime-related Shikimori REST API endpoints.
public actor AnimeService {
    private let networkManager: NetworkManager

    init(networkManager: NetworkManager) {
        self.networkManager = networkManager
    }

    /// Fetches a paginated list of anime with optional filters.
    ///
    /// - Parameters:
    ///   - page: Page number (1-based). Defaults to `1`.
    ///   - limit: Results per page. Capped at `50`. Defaults to `20`.
    ///   - order: Sort order. Defaults to `.ranked`.
    ///   - kind: Filter by anime type (e.g. `.tv`, `.movie`).
    ///   - status: Filter by airing status (e.g. `.ongoing`, `.released`).
    ///   - season: Filter by season string (e.g. `"summer_2017"`, `"2016"`, `"199x"`).
    ///   - score: Minimum score filter in the range 1–9.
    ///   - genre: Comma-separated genre IDs.
    ///   - studio: Comma-separated studio IDs.
    ///   - search: Full-text search query.
    /// - Returns: Array of ``Anime`` matching the given criteria.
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

        if let kind   { parameters["kind"]   = kind.rawValue   }
        if let status { parameters["status"] = status.rawValue }
        if let season { parameters["season"] = season         }
        if let score  { parameters["score"]  = String(score)  }
        if let genre  { parameters["genre"]  = genre          }
        if let studio { parameters["studio"] = studio         }
        if let search { parameters["search"] = search         }

        let endpoint = AnimeEndpoint.list(page: page, limit: min(limit, 50), parameters: parameters)
        return try await networkManager.requestArray(endpoint)
    }

    /// Fetches detailed information for a single anime.
    ///
    /// - Parameter id: Shikimori anime ID.
    /// - Returns: ``AnimeDetailed`` with all available fields.
    public func getAnime(id: Int) async throws -> AnimeDetailed {
        try await networkManager.request(AnimeEndpoint.detail(id: id))
    }

    /// Fetches the character and staff roles for an anime.
    ///
    /// - Parameter animeId: Shikimori anime ID.
    /// - Returns: Array of ``CharacterRole``.
    public func getRoles(animeId: Int) async throws -> [CharacterRole] {
        try await networkManager.requestArray(AnimeEndpoint.roles(animeId: animeId))
    }

    /// Fetches anime similar to the given title.
    ///
    /// - Parameter animeId: Shikimori anime ID.
    /// - Returns: Array of ``Anime``.
    public func getSimilar(animeId: Int) async throws -> [Anime] {
        try await networkManager.requestArray(AnimeEndpoint.similar(animeId: animeId))
    }

    /// Fetches related titles (sequels, prequels, adaptations, etc.).
    ///
    /// - Parameter animeId: Shikimori anime ID.
    /// - Returns: Array of ``Related``.
    public func getRelated(animeId: Int) async throws -> [Related] {
        try await networkManager.requestArray(AnimeEndpoint.related(animeId: animeId))
    }

    /// Fetches the franchise graph for an anime (nodes + directed links).
    ///
    /// - Parameter animeId: Shikimori anime ID.
    /// - Returns: ``Franchise`` containing nodes and links.
    public func getFranchise(animeId: Int) async throws -> Franchise {
        try await networkManager.request(AnimeEndpoint.franchise(animeId: animeId))
    }

    /// Fetches external links associated with an anime (e.g. MAL, ANN).
    ///
    /// - Parameter animeId: Shikimori anime ID.
    /// - Returns: Array of ``ExternalLink``.
    public func getExternalLinks(animeId: Int) async throws -> [ExternalLink] {
        try await networkManager.requestArray(AnimeEndpoint.externalLinks(animeId: animeId))
    }

    /// Fetches screenshots for an anime.
    ///
    /// - Parameter animeId: Shikimori anime ID.
    /// - Returns: Array of ``Screenshot``.
    public func getScreenshots(animeId: Int) async throws -> [Screenshot] {
        try await networkManager.requestArray(AnimeEndpoint.screenshots(animeId: animeId))
    }
}
