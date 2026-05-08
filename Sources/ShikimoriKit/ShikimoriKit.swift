import Foundation

/// The main entry point for interacting with the Shikimori API.
///
/// `ShikimoriClient` wires together the network layer, rate limiter, and domain-specific
/// services. Create a single instance and reuse it throughout your app.
///
/// ```swift
/// let client = ShikimoriClient(userAgent: "MyApp/1.0")
/// let anime  = try await client.anime.getAnime(id: 1)
/// ```
public final class ShikimoriClient {
    private let networkManager: NetworkManager
    private let rateLimiter: RateLimiter

    /// Service for anime-related endpoints.
    public let anime: AnimeService

    /// Service for character-related endpoints.
    public let character: CharacterService

    /// Service for executing GraphQL queries.
    public let graphQL: GraphQLService

    /// The configuration this client was initialized with.
    public let configuration: ShikimoriConfiguration

    /// Creates a client using the provided configuration.
    ///
    /// - Parameter configuration: Full configuration object. Defaults to `.default`.
    public init(configuration: ShikimoriConfiguration = .default) {
        self.configuration = configuration
        self.rateLimiter = RateLimiter()
        self.networkManager = NetworkManager(
            configuration: configuration,
            rateLimiter: rateLimiter
        )

        self.anime     = AnimeService(networkManager: networkManager)
        self.character = CharacterService(networkManager: networkManager)
        self.graphQL   = GraphQLService(networkManager: networkManager)
    }

    /// Creates a client with a custom User-Agent and an optional bearer token.
    ///
    /// - Parameters:
    ///   - userAgent: User-Agent string identifying your application (required).
    ///   - accessToken: OAuth2 bearer token for authenticated requests (optional).
    public convenience init(userAgent: String, accessToken: String? = nil) {
        self.init(configuration: ShikimoriConfiguration(
            userAgent: userAgent,
            accessToken: accessToken
        ))
    }
}

// MARK: - Convenience Methods

extension ShikimoriClient {
    /// Returns anime matching a search query.
    ///
    /// - Parameters:
    ///   - query: The search string.
    ///   - limit: Maximum number of results. Defaults to `10`.
    public func searchAnime(query: String, limit: Int = 10) async throws -> [Anime] {
        try await anime.getAnimes(page: 1, limit: limit, search: query)
    }

    /// Returns characters matching a search query.
    ///
    /// - Parameters:
    ///   - query: The search string.
    ///   - limit: Maximum number of results. Defaults to `10`.
    public func searchCharacter(query: String, limit: Int = 10) async throws -> [Character] {
        try await character.search(query: query, limit: limit)
    }

    /// Returns anime ordered by popularity (trending).
    ///
    /// - Parameter limit: Maximum number of results. Defaults to `20`.
    public func getTrendingAnime(limit: Int = 20) async throws -> [Anime] {
        try await anime.getAnimes(page: 1, limit: limit, order: .popularity)
    }

    /// Returns anime ordered by rating (top rated).
    ///
    /// - Parameter limit: Maximum number of results. Defaults to `20`.
    public func getTopRatedAnime(limit: Int = 20) async throws -> [Anime] {
        try await anime.getAnimes(page: 1, limit: limit, order: .ranked)
    }

    /// Returns currently airing anime ordered by popularity.
    ///
    /// - Parameter limit: Maximum number of results. Defaults to `20`.
    public func getOngoingAnime(limit: Int = 20) async throws -> [Anime] {
        try await anime.getAnimes(page: 1, limit: limit, order: .popularity, status: .ongoing)
    }

    /// Returns anime movies ordered by rating.
    ///
    /// - Parameter limit: Maximum number of results. Defaults to `20`.
    public func getAnimeMovies(limit: Int = 20) async throws -> [Anime] {
        try await anime.getAnimes(page: 1, limit: limit, order: .ranked, kind: .movie)
    }
}
