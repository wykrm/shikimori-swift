import Foundation

/// Character role in anime/manga
public struct CharacterRole: Codable, Hashable {
    public let roles: [String]
    public let rolesRussian: [String]
    public let character: Character
    public let person: Person?

    enum CodingKeys: String, CodingKey {
        case roles
        case rolesRussian = "roles_russian"
        case character, person
    }

    public init(
        roles: [String],
        rolesRussian: [String],
        character: Character,
        person: Person?
    ) {
        self.roles = roles
        self.rolesRussian = rolesRussian
        self.character = character
        self.person = person
    }
}
