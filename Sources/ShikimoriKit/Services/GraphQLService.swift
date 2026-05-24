import Foundation

/// GraphQL response wrapper
public struct GraphQLResponse<T: Decodable>: Decodable {
    public let data: T

    public init(data: T) {
        self.data = data
    }
}

/// Service for GraphQL queries
public actor GraphQLService {
    private let networkManager: NetworkManager

    init(networkManager: NetworkManager) {
        self.networkManager = networkManager
    }

    /// Execute GraphQL query
    /// - Parameter query: GraphQL query
    /// - Returns: Decoded response
    public func query<T: Decodable>(_ query: GraphQLQuery) async throws -> T {
        let endpoint = GraphQLEndpoint.query(query: query.query, variables: query.variables)
        let response: GraphQLResponse<T> = try await networkManager.request(endpoint)
        return response.data
    }
}

/// GraphQL query builder
public struct GraphQLQuery {
    let query: String
    let variables: [String: Any]?

    public init(query: String, variables: [String: Any]? = nil) {
        self.query = query
        self.variables = variables
    }
}

// MARK: - Predefined Queries

extension GraphQLQuery {
    /// Query for anime list
    /// - Parameters:
    ///   - page: Page number
    ///   - limit: Items per page
    ///   - kind: Anime type
    ///   - search: Search query
    /// - Returns: GraphQL query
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
            airedOn {
              year
              month
              day
            }
            releasedOn {
              year
              month
              day
            }
            season
            poster {
              originalUrl
              mainUrl
              previewUrl
              main2xUrl
              miniUrl
            }
            description
            genres {
              id
              name
              russian
              kind
            }
            studios {
              id
              name
              imageUrl
            }
          }
        }
        """

        var vars: [String: Any] = ["page": page, "limit": limit]
        if let kind = kind {
            vars["kind"] = kind
        }
        if let search = search {
            vars["search"] = search
        }

        return GraphQLQuery(query: query, variables: vars)
    }

    /// Query for characters list
    /// - Parameters:
    ///   - page: Page number
    ///   - limit: Items per page
    ///   - search: Search query
    /// - Returns: GraphQL query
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
            poster {
              originalUrl
              mainUrl
            }
            description
            isAnime
            seyu {
              id
              name
              russian
              poster {
                originalUrl
              }
            }
            animes {
              id
              name
              russian
              poster {
                originalUrl
              }
              kind
              score
              roles
            }
          }
        }
        """

        var vars: [String: Any] = ["page": page, "limit": limit]
        if let search = search {
            vars["search"] = search
        }

        return GraphQLQuery(query: query, variables: vars)
    }
}
