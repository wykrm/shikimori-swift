import Foundation

/// Detailed character model with full information
public struct CharacterDetailed: Codable, Identifiable, Hashable {
    public let id: Int
    public let name: String
    public let russian: String?
    public let japanese: String?
    public let image: CharacterImage
    public let url: String
    public let altname: String?
    public let description: String?
    public let descriptionHtml: String?
    public let descriptionSource: String?
    public let favouredBy: [User]?
    public let threadId: Int?
    public let topicId: Int?
    public let updatedAt: String?
    public let seyu: [Person]?
    public let animes: [CharacterAnime]?
    public let mangas: [CharacterManga]?

    enum CodingKeys: String, CodingKey {
        case id, name, russian, japanese, image, url, altname
        case description
        case descriptionHtml = "description_html"
        case descriptionSource = "description_source"
        case favouredBy = "favoured_by"
        case threadId = "thread_id"
        case topicId = "topic_id"
        case updatedAt = "updated_at"
        case seyu, animes, mangas
    }
}

/// User model (for favoured_by)
public struct User: Codable, Hashable {
    public let id: Int
    public let nickname: String
    public let avatar: String?
    public let image: UserImage?
    public let lastOnlineAt: String?

    enum CodingKeys: String, CodingKey {
        case id, nickname, avatar, image
        case lastOnlineAt = "last_online_at"
    }

    public init(
        id: Int,
        nickname: String,
        avatar: String?,
        image: UserImage?,
        lastOnlineAt: String?
    ) {
        self.id = id
        self.nickname = nickname
        self.avatar = avatar
        self.image = image
        self.lastOnlineAt = lastOnlineAt
    }
}

/// User image
public struct UserImage: Codable, Hashable {
    public let x160: String
    public let x148: String
    public let x80: String
    public let x64: String
    public let x48: String
    public let x32: String
    public let x16: String

    public init(
        x160: String,
        x148: String,
        x80: String,
        x64: String,
        x48: String,
        x32: String,
        x16: String
    ) {
        self.x160 = x160
        self.x148 = x148
        self.x80 = x80
        self.x64 = x64
        self.x48 = x48
        self.x32 = x32
        self.x16 = x16
    }
}
