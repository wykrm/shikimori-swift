import Foundation

/// Type of anime
public enum AnimeKind: String, Codable, CaseIterable {
    case tv
    case movie
    case ova
    case ona
    case special
    case music
    case tv13 = "tv_13"
    case tv24 = "tv_24"
    case tv48 = "tv_48"

    public var displayName: String {
        switch self {
        case .tv:
            return "TV"
        case .movie:
            return "Movie"
        case .ova:
            return "OVA"
        case .ona:
            return "ONA"
        case .special:
            return "Special"
        case .music:
            return "Music"
        case .tv13:
            return "TV (13 episodes)"
        case .tv24:
            return "TV (24 episodes)"
        case .tv48:
            return "TV (48 episodes)"
        }
    }
}
