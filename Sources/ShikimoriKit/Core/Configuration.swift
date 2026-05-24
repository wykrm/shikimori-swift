import Foundation

/// Configuration for Shikimori API client
public struct ShikimoriConfiguration {
    /// Base URL for Shikimori API
    public let baseURL: String

    /// User-Agent header value (required by Shikimori API)
    public let userAgent: String

    /// OAuth2 client ID (optional, required for authenticated requests)
    public let clientId: String?

    /// OAuth2 client secret (optional, required for authenticated requests)
    public let clientSecret: String?

    /// Access token for authenticated requests
    public let accessToken: String?

    /// Default configuration with standard values
    public static let `default` = ShikimoriConfiguration(
        baseURL: "https://shikimori.one",
        userAgent: "ShikimoriKit/1.0",
        clientId: nil,
        clientSecret: nil,
        accessToken: nil
    )

    /// Initialize configuration
    /// - Parameters:
    ///   - baseURL: Base URL for API (default: https://shikimori.one)
    ///   - userAgent: User-Agent header value (required)
    ///   - clientId: OAuth2 client ID (optional)
    ///   - clientSecret: OAuth2 client secret (optional)
    ///   - accessToken: Access token for authenticated requests (optional)
    public init(
        baseURL: String = "https://shikimori.one",
        userAgent: String,
        clientId: String? = nil,
        clientSecret: String? = nil,
        accessToken: String? = nil
    ) {
        self.baseURL = baseURL
        self.userAgent = userAgent
        self.clientId = clientId
        self.clientSecret = clientSecret
        self.accessToken = accessToken
    }
}

/// API version endpoints
public enum APIVersion {
    case v1
    case v2
    case graphql

    var path: String {
        switch self {
        case .v1:
            return "/api"
        case .v2:
            return "/api"
        case .graphql:
            return "/api/graphql"
        }
    }
}
