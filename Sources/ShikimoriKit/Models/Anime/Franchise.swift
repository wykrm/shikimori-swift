import Foundation

/// Franchise information with nodes and links
public struct Franchise: Codable, Hashable {
    public let links: [FranchiseLink]
    public let nodes: [FranchiseNode]
    public let currentId: Int

    enum CodingKeys: String, CodingKey {
        case links, nodes
        case currentId = "current_id"
    }

    public init(links: [FranchiseLink], nodes: [FranchiseNode], currentId: Int) {
        self.links = links
        self.nodes = nodes
        self.currentId = currentId
    }
}

/// Franchise link between nodes
public struct FranchiseLink: Codable, Hashable {
    public let id: Int
    public let sourceId: Int
    public let targetId: Int
    public let source: Int
    public let target: Int
    public let weight: Int
    public let relation: String

    enum CodingKeys: String, CodingKey {
        case id
        case sourceId = "source_id"
        case targetId = "target_id"
        case source, target, weight, relation
    }

    public init(
        id: Int,
        sourceId: Int,
        targetId: Int,
        source: Int,
        target: Int,
        weight: Int,
        relation: String
    ) {
        self.id = id
        self.sourceId = sourceId
        self.targetId = targetId
        self.source = source
        self.target = target
        self.weight = weight
        self.relation = relation
    }
}

/// Franchise node (anime/manga entry)
public struct FranchiseNode: Codable, Hashable {
    public let id: Int
    public let date: Int
    public let name: String
    public let imageUrl: String
    public let url: String
    public let year: Int?
    public let kind: String
    public let weight: Int

    enum CodingKeys: String, CodingKey {
        case id, date, name
        case imageUrl = "image_url"
        case url, year, kind, weight
    }

    public init(
        id: Int,
        date: Int,
        name: String,
        imageUrl: String,
        url: String,
        year: Int?,
        kind: String,
        weight: Int
    ) {
        self.id = id
        self.date = date
        self.name = name
        self.imageUrl = imageUrl
        self.url = url
        self.year = year
        self.kind = kind
        self.weight = weight
    }
}
