import Foundation

extension DateFormatter {
    /// Date formatter for Shikimori API dates (YYYY-MM-DD)
    static let shikimoriDate: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        return formatter
    }()

    /// Date formatter for Shikimori API date-time (ISO8601)
    static let shikimoriDateTime: ISO8601DateFormatter = {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return formatter
    }()
}

extension String {
    /// Convert Shikimori date string to Date
    var toShikimoriDate: Date? {
        DateFormatter.shikimoriDate.date(from: self)
    }

    /// Convert Shikimori date-time string to Date
    var toShikimoriDateTime: Date? {
        DateFormatter.shikimoriDateTime.date(from: self)
    }
}

extension Date {
    /// Convert Date to Shikimori date string
    var toShikimoriDateString: String {
        DateFormatter.shikimoriDate.string(from: self)
    }

    /// Convert Date to Shikimori date-time string
    var toShikimoriDateTimeString: String {
        DateFormatter.shikimoriDateTime.string(from: self)
    }
}
