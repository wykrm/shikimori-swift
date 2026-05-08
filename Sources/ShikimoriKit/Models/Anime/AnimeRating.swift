import Foundation

/// Age rating of anime
public enum AnimeRating: String, Codable, CaseIterable {
    case none
    case g
    case pg
    case pg13 = "pg_13"
    case r
    case rPlus = "r_plus"
    case rx

    public var displayName: String {
        switch self {
        case .none:
            return "None"
        case .g:
            return "G - All Ages"
        case .pg:
            return "PG - Children"
        case .pg13:
            return "PG-13 - Teens 13 or older"
        case .r:
            return "R - 17+ (violence & profanity)"
        case .rPlus:
            return "R+ - Mild Nudity"
        case .rx:
            return "Rx - Hentai"
        }
    }
}
