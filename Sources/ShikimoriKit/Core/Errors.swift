import Foundation

/// Errors that can occur when working with Shikimori API
public enum ShikimoriError: Error {
    case networkError(Error)
    case decodingError(Error)
    case invalidURL
    case invalidResponse
    case rateLimitExceeded
    case apiError(code: Int, message: String)
    case missingUserAgent
    case unauthorized
    case notFound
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
            return "User-Agent header is required"
        case .unauthorized:
            return "Unauthorized. Please check your credentials."
        case .notFound:
            return "Resource not found"
        case .serverError(let code):
            return "Server error: \(code)"
        }
    }
}
