import Foundation

/// Status of anime
public enum AnimeStatus: String, Codable, CaseIterable {
    case anons
    case ongoing
    case released

    public var displayName: String {
        switch self {
        case .anons:
            return "Announced"
        case .ongoing:
            return "Ongoing"
        case .released:
            return "Released"
        }
    }
}
