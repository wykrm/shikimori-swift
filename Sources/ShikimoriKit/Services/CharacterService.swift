import Foundation

/// Provides access to character-related Shikimori REST API endpoints.
public actor CharacterService {
    private let networkManager: NetworkManager

    init(networkManager: NetworkManager) {
        self.networkManager = networkManager
    }

    /// Fetches a paginated list of characters with an optional search filter.
    ///
    /// - Parameters:
    ///   - page: Page number (1-based). Defaults to `1`.
    ///   - limit: Results per page. Capped at `50`. Defaults to `20`.
    ///   - search: Full-text search query.
    /// - Returns: Array of ``Character``.
    public func getCharacters(
        page: Int = 1,
        limit: Int = 20,
        search: String? = nil
    ) async throws -> [Character] {
        let endpoint = CharacterEndpoint.list(page: page, limit: min(limit, 50), search: search)
        return try await networkManager.requestArray(endpoint)
    }

    /// Fetches detailed information for a single character.
    ///
    /// - Parameter id: Shikimori character ID.
    /// - Returns: ``CharacterDetailed`` with all available fields.
    public func getCharacter(id: Int) async throws -> CharacterDetailed {
        try await networkManager.request(CharacterEndpoint.detail(id: id))
    }

    /// Searches for characters by name.
    ///
    /// - Parameters:
    ///   - query: The search string.
    ///   - limit: Maximum number of results. Defaults to `10`.
    /// - Returns: Array of ``Character``.
    public func search(query: String, limit: Int = 10) async throws -> [Character] {
        try await networkManager.requestArray(CharacterEndpoint.search(query: query, limit: limit))
    }
}
