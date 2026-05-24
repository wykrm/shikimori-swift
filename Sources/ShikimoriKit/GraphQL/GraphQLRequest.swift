import Foundation

/// GraphQL request builder
public struct GraphQLRequest {
    public let query: String
    public let variables: [String: Any]?
    public let operationName: String?

    public init(
        query: String,
        variables: [String: Any]? = nil,
        operationName: String? = nil
    ) {
        self.query = query
        self.variables = variables
        self.operationName = operationName
    }

    /// Convert to JSON data
    public func toJSONData() throws -> Data {
        var json: [String: Any] = ["query": query]

        if let variables = variables {
            json["variables"] = variables
        }

        if let operationName = operationName {
            json["operationName"] = operationName
        }

        return try JSONSerialization.data(withJSONObject: json)
    }
}
