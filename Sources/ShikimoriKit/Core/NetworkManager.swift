import Foundation

/// Responsible for building and executing all HTTP requests to the Shikimori API.
///
/// `NetworkManager` is an `actor` to guarantee that shared state (rate limiter records,
/// decoder configuration) is accessed safely from concurrent async contexts.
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
        // Shikimori REST responses use snake_case keys
        self.decoder.keyDecodingStrategy = .convertFromSnakeCase
    }

    /// Executes a request and decodes the response body into a single `Decodable` value.
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        let urlRequest = try buildURLRequest(for: endpoint)
        await rateLimiter.waitIfNeeded()
        let (data, response) = try await session.data(for: urlRequest)
        await rateLimiter.recordRequest()
        try validateResponse(response, data: data)

        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            throw ShikimoriError.decodingError(error)
        }
    }

    /// Executes a request and decodes the response body into an array of `Decodable` values.
    func requestArray<T: Decodable>(_ endpoint: Endpoint) async throws -> [T] {
        let urlRequest = try buildURLRequest(for: endpoint)
        await rateLimiter.waitIfNeeded()
        let (data, response) = try await session.data(for: urlRequest)
        await rateLimiter.recordRequest()
        try validateResponse(response, data: data)

        do {
            return try decoder.decode([T].self, from: data)
        } catch {
            throw ShikimoriError.decodingError(error)
        }
    }

    // MARK: - Private Helpers

    private func buildURLRequest(for endpoint: Endpoint) throws -> URLRequest {
        guard var components = URLComponents(string: configuration.baseURL + endpoint.path) else {
            throw ShikimoriError.invalidURL
        }

        if let queryItems = endpoint.queryItems, !queryItems.isEmpty {
            components.queryItems = queryItems
        }

        guard let url = components.url else {
            throw ShikimoriError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        request.httpBody = endpoint.body

        request.setValue(configuration.userAgent, forHTTPHeaderField: "User-Agent")
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        for (key, value) in endpoint.headers {
            request.setValue(value, forHTTPHeaderField: key)
        }

        if let accessToken = configuration.accessToken {
            request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        }

        return request
    }

    private func validateResponse(_ response: URLResponse, data: Data) throws {
        guard let httpResponse = response as? HTTPURLResponse else {
            throw ShikimoriError.invalidResponse
        }

        switch httpResponse.statusCode {
        case 200...299:
            return
        case 401:
            throw ShikimoriError.unauthorized
        case 404:
            throw ShikimoriError.notFound
        case 429:
            throw ShikimoriError.rateLimitExceeded
        case 500...599:
            throw ShikimoriError.serverError(code: httpResponse.statusCode)
        default:
            if let errorResponse = try? JSONDecoder().decode(APIErrorResponse.self, from: data) {
                throw ShikimoriError.apiError(code: httpResponse.statusCode, message: errorResponse.message)
            }
            throw ShikimoriError.apiError(code: httpResponse.statusCode, message: "Unknown error")
        }
    }
}

// MARK: - Internal Types

/// Generic error body returned by the Shikimori API.
private struct APIErrorResponse: Decodable {
    let message: String
}
