import Foundation

/// Supported HTTP methods.
public enum HTTPMethod: String {
    case get    = "GET"
    case post   = "POST"
    case put    = "PUT"
    case patch  = "PATCH"
    case delete = "DELETE"
}

/// Describes a single API endpoint — its path, HTTP method, query parameters, body, and headers.
public protocol Endpoint {
    var path: String { get }
    var method: HTTPMethod { get }
    var queryItems: [URLQueryItem]? { get }
    var body: Data? { get }
    var headers: [String: String] { get }
}

extension Endpoint {
    public var queryItems: [URLQueryItem]? { nil }
    public var body: Data? { nil }
    public var headers: [String: String] { [:] }
}

// MARK: - Anime Endpoints

enum AnimeEndpoint: Endpoint {
    case list(page: Int, limit: Int, parameters: [String: String])
    case detail(id: Int)
    case roles(animeId: Int)
    case similar(animeId: Int)
    case related(animeId: Int)
    case franchise(animeId: Int)
    case externalLinks(animeId: Int)
    case screenshots(animeId: Int)

    var path: String {
        switch self {
        case .list:
            return "/api/animes"
        case .detail(let id):
            return "/api/animes/\(id)"
        case .roles(let animeId):
            return "/api/animes/\(animeId)/roles"
        case .similar(let animeId):
            return "/api/animes/\(animeId)/similar"
        case .related(let animeId):
            return "/api/animes/\(animeId)/related"
        case .franchise(let animeId):
            return "/api/animes/\(animeId)/franchise"
        case .externalLinks(let animeId):
            return "/api/animes/\(animeId)/external_links"
        case .screenshots(let animeId):
            return "/api/animes/\(animeId)/screenshots"
        }
    }

    var method: HTTPMethod { .get }

    var queryItems: [URLQueryItem]? {
        switch self {
        case .list(let page, let limit, let parameters):
            var items = [
                URLQueryItem(name: "page", value: String(page)),
                URLQueryItem(name: "limit", value: String(limit))
            ]
            for (key, value) in parameters {
                items.append(URLQueryItem(name: key, value: value))
            }
            return items
        default:
            return nil
        }
    }
}

// MARK: - Character Endpoints

enum CharacterEndpoint: Endpoint {
    case list(page: Int, limit: Int, search: String?)
    case detail(id: Int)
    case search(query: String, limit: Int)

    var path: String {
        switch self {
        case .list:
            return "/api/characters"
        case .detail(let id):
            return "/api/characters/\(id)"
        case .search:
            return "/api/characters/search"
        }
    }

    var method: HTTPMethod { .get }

    var queryItems: [URLQueryItem]? {
        switch self {
        case .list(let page, let limit, let search):
            var items = [
                URLQueryItem(name: "page", value: String(page)),
                URLQueryItem(name: "limit", value: String(limit))
            ]
            if let search {
                items.append(URLQueryItem(name: "search", value: search))
            }
            return items
        case .search(let query, let limit):
            return [
                URLQueryItem(name: "search", value: query),
                URLQueryItem(name: "limit", value: String(limit))
            ]
        default:
            return nil
        }
    }
}

// MARK: - GraphQL Endpoint

enum GraphQLEndpoint: Endpoint {
    case query(query: String, variables: [String: Any]?)

    var path: String { "/api/graphql" }
    var method: HTTPMethod { .post }

    var body: Data? {
        switch self {
        case .query(let query, let variables):
            var json: [String: Any] = ["query": query]
            if let variables { json["variables"] = variables }
            return try? JSONSerialization.data(withJSONObject: json)
        }
    }

    var headers: [String: String] {
        ["Content-Type": "application/json"]
    }
}
