import Foundation

/// Errors that can be thrown by ShikimoriKit.
public enum ShikimoriError: Error {
    /// A network-level error occurred (e.g. no connection).
    case networkError(Error)
    /// The server response could not be decoded into the expected type.
    case decodingError(Error)
    /// The URL could not be constructed from the given parameters.
    case invalidURL
    /// The server returned a response that is not a valid HTTP response.
    case invalidResponse
    /// The request was rejected because the API rate limit was exceeded.
    case rateLimitExceeded
    /// The API returned an error with a specific HTTP status code and message.
    case apiError(code: Int, message: String)
    /// No `User-Agent` header was provided (required by Shikimori).
    case missingUserAgent
    /// The request requires authentication, but no valid credentials were supplied.
    case unauthorized
    /// The requested resource does not exist.
    case notFound
    /// The server returned a 5xx error.
    case serverError(code: Int)
}

extension ShikimoriError: LocalizedError {
    public var errorDescription: String? {
        switch self {
        case .networkError(let error):
            return "Network error: \(error.localizedDescription)"
        case .decodingError(let error):
            return "Failed to decode response: \(error.localizedDescription)"
        case .invalidURL:
            return "Invalid URL"
        case .invalidResponse:
            return "Invalid response from server"
        case .rateLimitExceeded:
            return "Rate limit exceeded. Please wait before making more requests."
        case .apiError(let code, let message):
            return "API error (\(code)): \(message)"
        case .missingUserAgent:
            return "A User-Agent header is required by the Shikimori API"
        case .unauthorized:
            return "Unauthorized — check your credentials or access token"
        case .notFound:
            return "Resource not found"
        case .serverError(let code):
            return "Server error: \(code)"
        }
    }
}
