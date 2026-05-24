import Foundation

/// Network manager for making API requests
actor NetworkManager {
    private let session: URLSession
    private let configuration: ShikimoriConfiguration
    private let rateLimiter: RateLimiter
    private let decoder: JSONDecoder

    init(
        configuration: ShikimoriConfiguration,
        rateLimiter: RateLimiter,
        session: URLSession = .shared
    ) {
        self.configuration = configuration
        self.rateLimiter = rateLimiter
        self.session = session

        self.decoder = JSONDecoder()
        self.decoder.keyDecodingStrategy = .convertFromSnakeCase
    }

    /// Make a request that returns a single object
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        let urlRequest = try buildURLRequest(for: endpoint)

        // Wait for rate limiter
        await rateLimiter.waitIfNeeded()

        // Make request
        let (data, response) = try await session.data(for: urlRequest)

        // Record request
        await rateLimiter.recordRequest()

        // Validate response
        try validateResponse(response, data: data)

        // Decode response
        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            throw ShikimoriError.decodingError(error)
        }
    }

    /// Make a request that returns an array
    func requestArray<T: Decodable>(_ endpoint: Endpoint) async throws -> [T] {
        let urlRequest = try buildURLRequest(for: endpoint)

        // Wait for rate limiter
        await rateLimiter.waitIfNeeded()

        // Make request
        let (data, response) = try await session.data(for: urlRequest)

        // Record request
        await rateLimiter.recordRequest()

        // Validate response
        try validateResponse(response, data: data)

        // Decode response
        do {
            return try decoder.decode([T].self, from: data)
        } catch {
            throw ShikimoriError.decodingError(error)
        }
    }

    /// Build URLRequest from endpoint
    private func buildURLRequest(for endpoint: Endpoint) throws -> URLRequest {
        // Build URL
        guard var components = URLComponents(string: configuration.baseURL + endpoint.path) else {
            throw ShikimoriError.invalidURL
        }

        // Add query items
        if let queryItems = endpoint.queryItems, !queryItems.isEmpty {
            components.queryItems = queryItems
        }

        guard let url = components.url else {
            throw ShikimoriError.invalidURL
        }

        // Create request
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        request.httpBody = endpoint.body

        // Add headers
        request.setValue(configuration.userAgent, forHTTPHeaderField: "User-Agent")
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        // Add endpoint-specific headers
        for (key, value) in endpoint.headers {
            request.setValue(value, forHTTPHeaderField: key)
        }

        // Add authorization if available
        if let accessToken = configuration.accessToken {
            request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        }

        return request
    }

    /// Validate HTTP response
    private func validateResponse(_ response: URLResponse, data: Data) throws {
        guard let httpResponse = response as? HTTPURLResponse else {
            throw ShikimoriError.invalidResponse
        }

        switch httpResponse.statusCode {
        case 200...299:
            return // Success
        case 401:
            throw ShikimoriError.unauthorized
        case 404:
            throw ShikimoriError.notFound
        case 429:
            throw ShikimoriError.rateLimitExceeded
        case 500...599:
            throw ShikimoriError.serverError(code: httpResponse.statusCode)
        default:
            // Try to parse error message
            if let errorResponse = try? JSONDecoder().decode(ErrorResponse.self, from: data) {
                throw ShikimoriError.apiError(code: httpResponse.statusCode, message: errorResponse.message)
            }
            throw ShikimoriError.apiError(code: httpResponse.statusCode, message: "Unknown error")
        }
    }
}

/// Error response from API
private struct ErrorResponse: Decodable {
    let message: String
}
