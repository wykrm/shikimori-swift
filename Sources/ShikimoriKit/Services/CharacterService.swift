import Foundation

/// Service for working with characters
public actor CharacterService {
    private let networkManager: NetworkManager

    init(networkManager: NetworkManager) {
        self.networkManager = networkManager
    }

    /// Get list of characters
    /// - Parameters:
    ///   - page: Page number (default: 1)
    ///   - limit: Items per page (max: 50, default: 20)
    ///   - search: Search query
    /// - Returns: Array of characters
    public func getCharacters(
        page: Int = 1,
        limit: Int = 20,
        search: String? = nil
    ) async throws -> [Character] {
        let endpoint = CharacterEndpoint.list(
            page: page,
            limit: min(limit, 50),
            search: search
        )
        return try await networkManager.requestArray(endpoint)
    }

    /// Get detailed character information
    /// - Parameter id: Character ID
    /// - Returns: Detailed character
    public func getCharacter(id: Int) async throws -> CharacterDetailed {
        let endpoint = CharacterEndpoint.detail(id: id)
        return try await networkManager.request(endpoint)
    }

    /// Search characters
    /// - Parameters:
    ///   - query: Search query
    ///   - limit: Maximum results (default: 10)
    /// - Returns: Array of characters
    public func search(query: String, limit: Int = 10) async throws -> [Character] {
        let endpoint = CharacterEndpoint.search(query: query, limit: limit)
        return try await networkManager.requestArray(endpoint)
    }
}
