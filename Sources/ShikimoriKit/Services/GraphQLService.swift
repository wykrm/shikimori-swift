import Foundation

/// A typed wrapper around a GraphQL response envelope.
///
/// Shikimori's GraphQL API wraps every response in `{ "data": { ... } }`.
/// `GraphQLResponse` handles that outer layer so callers receive the inner data directly.
public struct GraphQLResponse<T: Decodable>: Decodable {
    public let data: T
}

/// A GraphQL query together with optional variables.
public struct GraphQLQuery {
    /// The raw GraphQL query string.
    public let query: String
    /// Optional variable dictionary passed alongside the query.
    public let variables: [String: Any]?

    /// Creates a new GraphQL query.
    ///
    /// - Parameters:
    ///   - query: A valid GraphQL query string.
    ///   - variables: Key-value pairs that map to the query's `$variable` declarations.
    public init(query: String, variables: [String: Any]? = nil) {
        self.query = query
        self.variables = variables
    }
}

/// Provides access to the Shikimori GraphQL API.
public actor GraphQLService {
    private let networkManager: NetworkManager

    init(networkManager: NetworkManager) {
        self.networkManager = networkManager
    }

    /// Executes a GraphQL query and decodes the response into `T`.
    ///
    /// - Parameter query: A ``GraphQLQuery`` value describing the operation.
    /// - Returns: The decoded `data` field from the GraphQL response.
    public func query<T: Decodable>(_ query: GraphQLQuery) async throws -> T {
        let endpoint = GraphQLEndpoint.query(query: query.query, variables: query.variables)
        let response: GraphQLResponse<T> = try await networkManager.request(endpoint)
        return response.data
    }
}

// MARK: - Predefined Queries

extension GraphQLQuery {
    /// Builds a paginated anime list query.
    ///
    /// - Parameters:
    ///   - page: Page number. Defaults to `1`.
    ///   - limit: Results per page. Defaults to `20`.
    ///   - kind: Anime kind filter string (e.g. `"movie"`).
    ///   - search: Full-text search query.
    public static func animes(
        page: Int = 1,
        limit: Int = 20,
        kind: String? = nil,
        search: String? = nil
    ) -> GraphQLQuery {
        let query = """
        query GetAnimes($page: PositiveInt, $limit: PositiveInt, $kind: AnimeKindString, $search: String) {
          animes(page: $page, limit: $limit, kind: $kind, search: $search) {
            id
            name
            russian
            english
            japanese
            kind
            rating
            score
            status
            episodes
            episodesAired
            duration
            airedOn { year month day }
            releasedOn { year month day }
            season
            poster { originalUrl mainUrl previewUrl main2xUrl miniUrl }
            description
            genres { id name russian kind }
            studios { id name imageUrl }
          }
        }
        """

        var vars: [String: Any] = ["page": page, "limit": limit]
        if let kind   { vars["kind"]   = kind   }
        if let search { vars["search"] = search }

        return GraphQLQuery(query: query, variables: vars)
    }

    /// Builds a paginated character list query.
    ///
    /// - Parameters:
    ///   - page: Page number. Defaults to `1`.
    ///   - limit: Results per page. Defaults to `20`.
    ///   - search: Full-text search query.
    public static func characters(
        page: Int = 1,
        limit: Int = 20,
        search: String? = nil
    ) -> GraphQLQuery {
        let query = """
        query GetCharacters($page: PositiveInt, $limit: PositiveInt, $search: String) {
          characters(page: $page, limit: $limit, search: $search) {
            id
            name
            russian
            japanese
            poster { originalUrl mainUrl }
            description
            isAnime
            seyu {
              id name russian
              poster { originalUrl }
            }
            animes {
              id name russian
              poster { originalUrl }
              kind score roles
            }
          }
        }
        """

        var vars: [String: Any] = ["page": page, "limit": limit]
        if let search { vars["search"] = search }

        return GraphQLQuery(query: query, variables: vars)
    }
}
