import Foundation

extension URLComponents {
    /// Build Shikimori API URL
    /// - Parameters:
    ///   - baseURL: Base URL
    ///   - path: API path
    ///   - queryItems: Query parameters
    /// - Returns: URLComponents
    static func shikimoriURL(
        baseURL: String,
        path: String,
        queryItems: [URLQueryItem]? = nil
    ) -> URLComponents? {
        guard var components = URLComponents(string: baseURL + path) else {
            return nil
        }

        if let queryItems = queryItems, !queryItems.isEmpty {
            components.queryItems = queryItems
        }

        return components
    }
}

extension URL {
    /// Get full Shikimori URL from relative path
    /// - Parameters:
    ///   - relativePath: Relative path (e.g., "/animes/1")
    ///   - baseURL: Base URL (default: https://shikimori.one)
    /// - Returns: Full URL
    static func shikimoriURL(
        relativePath: String,
        baseURL: String = "https://shikimori.one"
    ) -> URL? {
        URL(string: baseURL + relativePath)
    }
}
