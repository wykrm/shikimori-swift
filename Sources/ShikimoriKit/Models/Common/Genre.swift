import Foundation

/// Genre model
public struct Genre: Codable, Identifiable, Hashable {
    public let id: Int
    public let name: String
    public let russian: String
    public let kind: String

    public init(id: Int, name: String, russian: String, kind: String) {
        self.id = id
        self.name = name
        self.russian = russian
        self.kind = kind
    }
}
