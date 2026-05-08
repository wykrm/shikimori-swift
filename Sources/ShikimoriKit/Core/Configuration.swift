import Foundation

/// Configuration for the Shikimori API client.
///
/// Use `ShikimoriConfiguration` to customize the base URL, set a User-Agent (required by the API),
/// and optionally provide OAuth2 credentials for authenticated requests.
public struct ShikimoriConfiguration {
    /// Base URL of the Shikimori API. Defaults to `https://shikimori.one`.
    public let baseURL: String

    /// The `User-Agent` header sent with every request.
    ///
    /// Shikimori requires a descriptive User-Agent that identifies your application.
    /// Example: `"MyAnimeApp/1.0"`.
    public let userAgent: String

    /// OAuth2 client ID. Required only for authenticated endpoints.
    public let clientId: String?

    /// OAuth2 client secret. Required only for authenticated endpoints.
    public let clientSecret: String?

    /// Bearer access token. When provided, it is included in the `Authorization` header.
    public let accessToken: String?

    /// Default configuration using the library's own User-Agent and no authentication.
    public static let `default` = ShikimoriConfiguration(
        baseURL: "https://shikimori.one",
        userAgent: "ShikimoriKit/1.0",
        clientId: nil,
        clientSecret: nil,
        accessToken: nil
    )

    /// Creates a new configuration.
    ///
    /// - Parameters:
    ///   - baseURL: Base URL for the API. Defaults to `https://shikimori.one`.
    ///   - userAgent: User-Agent string identifying your app (required).
    ///   - clientId: OAuth2 client ID (optional).
    ///   - clientSecret: OAuth2 client secret (optional).
    ///   - accessToken: Bearer token for authenticated requests (optional).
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
