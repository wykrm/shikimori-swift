import Foundation

/// A low-level GraphQL request that supports an optional `operationName`.
///
/// For most use cases, ``GraphQLQuery`` is sufficient. Use `GraphQLRequest` when you
/// need to set a named operation (useful for tooling and query batching).
public struct GraphQLRequest {
    /// The raw GraphQL query string.
    public let query: String
    /// Optional variable dictionary passed alongside the query.
    public let variables: [String: Any]?
    /// Optional operation name (used for query batching and tooling).
    public let operationName: String?

    /// Creates a new request.
    ///
    /// - Parameters:
    ///   - query: A valid GraphQL query string.
    ///   - variables: Key-value pairs that map to the query's `$variable` declarations.
    ///   - operationName: Named operation to execute (optional).
    public init(
        query: String,
        variables: [String: Any]? = nil,
        operationName: String? = nil
    ) {
        self.query         = query
        self.variables     = variables
        self.operationName = operationName
    }

    /// Serializes the request into JSON data suitable for the request body.
    public func toJSONData() throws -> Data {
        var json: [String: Any] = ["query": query]
        if let variables     { json["variables"]     = variables     }
        if let operationName { json["operationName"] = operationName }
        return try JSONSerialization.data(withJSONObject: json)
    }
}
