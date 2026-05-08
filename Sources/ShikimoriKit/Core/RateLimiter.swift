import Foundation

/// Enforces Shikimori API rate limits: 5 requests per second and 90 requests per minute.
///
/// `RateLimiter` is an `actor` so that timestamps are updated and checked atomically
/// without data races across concurrent callers.
actor RateLimiter {
    private let maxRequestsPerSecond = 5
    private let maxRequestsPerMinute = 90

    private var requestsPerSecond: [Date] = []
    private var requestsPerMinute: [Date] = []

    /// Suspends the caller until the next request can be sent without violating the rate limits.
    func waitIfNeeded() async {
        cleanOldRequests()

        while requestsPerSecond.count >= maxRequestsPerSecond {
            try? await Task.sleep(nanoseconds: 200_000_000) // wait 0.2 s
            cleanOldRequests()
        }

        while requestsPerMinute.count >= maxRequestsPerMinute {
            try? await Task.sleep(nanoseconds: 1_000_000_000) // wait 1 s
            cleanOldRequests()
        }
    }

    /// Records that a request was made right now.
    func recordRequest() {
        let now = Date()
        requestsPerSecond.append(now)
        requestsPerMinute.append(now)
    }

    // MARK: - Private

    private func cleanOldRequests() {
        let now = Date()
        requestsPerSecond.removeAll { $0 < now.addingTimeInterval(-1) }
        requestsPerMinute.removeAll { $0 < now.addingTimeInterval(-60) }
    }
}
