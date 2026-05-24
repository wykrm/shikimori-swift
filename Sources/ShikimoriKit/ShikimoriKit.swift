import Foundation

/// Main Shikimori API client
public final class ShikimoriClient {
    private let networkManager: NetworkManager
    private let rateLimiter: RateLimiter

    /// Anime service for working with anime
    public let anime: AnimeService

    /// Character service for working with characters
    public let character: CharacterService

    /// GraphQL service for GraphQL queries
    public let graphQL: GraphQLService

    /// Configuration used by the client
    public let configuration: ShikimoriConfiguration

    /// Initialize Shikimori client with configuration
    /// - Parameter configuration: Client configuration (default: .default)
    public init(configuration: ShikimoriConfiguration = .default) {
        self.configuration = configuration
        self.rateLimiter = RateLimiter()
        self.networkManager = NetworkManager(
            configuration: configuration,
            rateLimiter: rateLimiter
        )

        self.anime = AnimeService(networkManager: networkManager)
        self.character = CharacterService(networkManager: networkManager)
        self.graphQL = GraphQLService(networkManager: networkManager)
    }

    /// Initialize Shikimori client with custom user agent
    /// - Parameters:
    ///   - userAgent: User-Agent header value
    ///   - accessToken: Optional access token for authenticated requests
    public convenience init(userAgent: String, accessToken: String? = nil) {
        let configuration = ShikimoriConfiguration(
            userAgent: userAgent,
            accessToken: accessToken
        )
        self.init(configuration: configuration)
    }
}

// MARK: - Convenience Methods

extension ShikimoriClient {
    /// Search anime by query
    /// - Parameters:
    ///   - query: Search query
    ///   - limit: Maximum results (default: 10)
    /// - Returns: Array of anime
    public func searchAnime(query: String, limit: Int = 10) async throws -> [Anime] {
        try await anime.getAnimes(
            page: 1,
            limit: limit,
            search: query
        )
    }

    /// Search characters by query
    /// - Parameters:
    ///   - query: Search query
    ///   - limit: Maximum results (default: 10)
    /// - Returns: Array of characters
    public func searchCharacter(query: String, limit: Int = 10) async throws -> [Character] {
        try await character.search(query: query, limit: limit)
    }

    /// Get trending anime (ordered by popularity)
    /// - Parameter limit: Maximum results (default: 20)
    /// - Returns: Array of anime
    public func getTrendingAnime(limit: Int = 20) async throws -> [Anime] {
        try await anime.getAnimes(
            page: 1,
            limit: limit,
            order: .popularity
        )
    }

    /// Get top rated anime
    /// - Parameter limit: Maximum results (default: 20)
    /// - Returns: Array of anime
    public func getTopRatedAnime(limit: Int = 20) async throws -> [Anime] {
        try await anime.getAnimes(
            page: 1,
            limit: limit,
            order: .ranked
        )
    }

    /// Get ongoing anime
    /// - Parameter limit: Maximum results (default: 20)
    /// - Returns: Array of anime
    public func getOngoingAnime(limit: Int = 20) async throws -> [Anime] {
        try await anime.getAnimes(
            page: 1,
            limit: limit,
            order: .popularity,
            status: .ongoing
        )
    }

    /// Get anime movies
    /// - Parameter limit: Maximum results (default: 20)
    /// - Returns: Array of anime movies
    public func getAnimeMovies(limit: Int = 20) async throws -> [Anime] {
        try await anime.getAnimes(
            page: 1,
            limit: limit,
            order: .ranked,
            kind: .movie
        )
    }
}
