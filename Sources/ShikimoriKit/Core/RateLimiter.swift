import Foundation

/// Rate limiter to comply with Shikimori API limits (5 RPS, 90 RPM)
actor RateLimiter {
    /// Maximum requests per second (5 RPS)
    private let maxRequestsPerSecond = 5

    /// Maximum requests per minute (90 RPM)
    private let maxRequestsPerMinute = 90

    /// Track requests in the last second
    private var requestsPerSecond: [Date] = []

    /// Track requests in the last minute
    private var requestsPerMinute: [Date] = []

    /// Wait if rate limit would be exceeded
    func waitIfNeeded() async {
        await cleanOldRequests()

        // Wait if we've hit the per-second limit
        while requestsPerSecond.count >= maxRequestsPerSecond {
            try? await Task.sleep(nanoseconds: 200_000_000) // 0.2 seconds
            await cleanOldRequests()
        }

        // Wait if we've hit the per-minute limit
        while requestsPerMinute.count >= maxRequestsPerMinute {
            try? await Task.sleep(nanoseconds: 1_000_000_000) // 1 second
            await cleanOldRequests()
        }
    }

    /// Record that a request was made
    func recordRequest() {
        let now = Date()
        requestsPerSecond.append(now)
        requestsPerMinute.append(now)
    }

    /// Remove old requests from tracking arrays
    private func cleanOldRequests() {
        let now = Date()
        let oneSecondAgo = now.addingTimeInterval(-1)
        let oneMinuteAgo = now.addingTimeInterval(-60)

        requestsPerSecond.removeAll { $0 < oneSecondAgo }
        requestsPerMinute.removeAll { $0 < oneMinuteAgo }
    }
}
