import Foundation

/// Predefined GraphQL queries for characters
public enum CharacterQueries {
    /// Full character query with all fields
    public static let fullCharacterQuery = """
    query GetCharacter($ids: String!) {
      characters(ids: $ids, limit: 1) {
        id
        name
        russian
        japanese
        poster {
          originalUrl
          mainUrl
        }
        description
        descriptionHtml
        descriptionSource
        isAnime
        isManga
        isRanobe
        threadId
        updatedAt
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
          status
          roles
          role
        }
        mangas {
          id
          name
          russian
          poster {
            originalUrl
          }
          kind
          score
          status
          roles
          role
        }
      }
    }
    """

    /// Character list query
    public static let characterListQuery = """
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
      }
    }
    """

    /// Create character list query with variables
    public static func characterList(
        page: Int = 1,
        limit: Int = 20,
        search: String? = nil
    ) -> GraphQLQuery {
        var variables: [String: Any] = [
            "page": page,
            "limit": limit
        ]

        if let search = search {
            variables["search"] = search
        }

        return GraphQLQuery(query: characterListQuery, variables: variables)
    }

    /// Create full character query with variables
    public static func fullCharacter(id: Int) -> GraphQLQuery {
        GraphQLQuery(
            query: fullCharacterQuery,
            variables: ["ids": String(id)]
        )
    }
}
