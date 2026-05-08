import Foundation

/// External link model
public struct ExternalLink: Codable, Hashable {
    public let id: Int?
    public let kind: String
    public let url: String
    public let source: String?
    public let entryId: Int?
    public let entryType: String?
    public let createdAt: String?
    public let updatedAt: String?

    enum CodingKeys: String, CodingKey {
        case id, kind, url, source
        case entryId = "entry_id"
        case entryType = "entry_type"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }

    public init(
        id: Int?,
        kind: String,
        url: String,
        source: String?,
        entryId: Int?,
        entryType: String?,
        createdAt: String?,
        updatedAt: String?
    ) {
        self.id = id
        self.kind = kind
        self.url = url
        self.source = source
        self.entryId = entryId
        self.entryType = entryType
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
}
