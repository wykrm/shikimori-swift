import Foundation

/// Predefined GraphQL queries for anime
public enum AnimeQueries {
    /// Full anime query with all fields
    public static let fullAnimeQuery = """
    query GetAnime($id: String!) {
      animes(ids: $id, limit: 1) {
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
        descriptionHtml
        descriptionSource
        franchise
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
        screenshots {
          originalUrl
          x166Url
          x332Url
        }
        videos {
          id
          url
          name
          kind
          playerUrl
          imageUrl
        }
        scoresStats {
          score
          count
        }
        statusesStats {
          status
          count
        }
      }
    }
    """

    /// Anime list query
    public static let animeListQuery = """
    query GetAnimes($page: PositiveInt, $limit: PositiveInt, $kind: AnimeKindString, $status: AnimeStatusString, $search: String, $order: OrderEnum) {
      animes(page: $page, limit: $limit, kind: $kind, status: $status, search: $search, order: $order) {
        id
        name
        russian
        kind
        score
        status
        episodes
        episodesAired
        poster {
          originalUrl
          mainUrl
        }
      }
    }
    """

    /// Create anime list query with variables
    public static func animeList(
        page: Int = 1,
        limit: Int = 20,
        kind: String? = nil,
        status: String? = nil,
        search: String? = nil,
        order: String = "ranked"
    ) -> GraphQLQuery {
        var variables: [String: Any] = [
            "page": page,
            "limit": limit,
            "order": order
        ]

        if let kind = kind {
            variables["kind"] = kind
        }
        if let status = status {
            variables["status"] = status
        }
        if let search = search {
            variables["search"] = search
        }

        return GraphQLQuery(query: animeListQuery, variables: variables)
    }

    /// Create full anime query with variables
    public static func fullAnime(id: Int) -> GraphQLQuery {
        GraphQLQuery(
            query: fullAnimeQuery,
            variables: ["id": String(id)]
        )
    }
}
