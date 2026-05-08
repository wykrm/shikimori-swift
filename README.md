# ShikimoriKit

A Swift package for interacting with the [Shikimori](https://shikimori.one) API — one of the largest anime and manga databases and communities in the Russian-speaking world.

## Features

- **REST API v1/v2** — search anime, fetch detailed info, roles, screenshots, franchise graphs, and more
- **GraphQL API** — predefined queries and support for fully custom queries
- **Built-in rate limiting** — automatically respects Shikimori's 5 RPS / 90 RPM limits
- **Async/await** — modern Swift concurrency throughout
- **Type-safe models** — fully decoded response types with `Codable` conformance
- **Zero dependencies** — no third-party packages required

## Requirements

| Platform | Minimum version |
|----------|----------------|
| iOS      | 15.0           |
| macOS    | 12.0           |
| tvOS     | 15.0           |
| watchOS  | 8.0            |

- Swift 5.9+
- Xcode 15.0+

## Installation

### Swift Package Manager

Add the package to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/wykrm/shikimori-swift.git", from: "1.0.0")
],
targets: [
    .target(name: "YourTarget", dependencies: ["ShikimoriKit"])
]
```

Or in Xcode: **File → Add Package Dependencies** and enter the repository URL.

## Quick Start

```swift
import ShikimoriKit

// Shikimori requires a descriptive User-Agent for every request
let client = ShikimoriClient(userAgent: "MyAnimeApp/1.0")

// Search anime
let results = try await client.searchAnime(query: "Cowboy Bebop", limit: 5)

// Fetch detailed anime info
let anime = try await client.anime.getAnime(id: 1)
print(anime.name)      // "Cowboy Bebop"
print(anime.score)     // "8.78"

// Fetch character details
let character = try await client.character.getCharacter(id: 1)
print(character.name)  // "Spike Spiegel"
```

## Usage

### Anime

```swift
// Paginated list with filters
let tvShows = try await client.anime.getAnimes(
    page: 1,
    limit: 20,
    order: .ranked,
    kind: .tv,
    status: .released,
    score: 8           // minimum score
)

// Convenience methods
let trending  = try await client.getTrendingAnime(limit: 20)
let topRated  = try await client.getTopRatedAnime(limit: 20)
let ongoing   = try await client.getOngoingAnime(limit: 20)
let movies    = try await client.getAnimeMovies(limit: 20)

// Detailed info
let details     = try await client.anime.getAnime(id: 1)
let roles       = try await client.anime.getRoles(animeId: 1)
let similar     = try await client.anime.getSimilar(animeId: 1)
let related     = try await client.anime.getRelated(animeId: 1)
let franchise   = try await client.anime.getFranchise(animeId: 1)
let screenshots = try await client.anime.getScreenshots(animeId: 1)
let links       = try await client.anime.getExternalLinks(animeId: 1)
```

### Characters

```swift
// Search
let characters = try await client.searchCharacter(query: "Spike", limit: 5)

// Paginated list
let page = try await client.character.getCharacters(page: 1, limit: 20)

// Detailed info
let character = try await client.character.getCharacter(id: 1)
print(character.seyu?.map(\.name))    // voice actors
print(character.animes?.map(\.name))  // appeared in
```

### GraphQL

```swift
// Predefined queries
let animes: MyAnimesResponse = try await client.graphQL.query(
    .animes(page: 1, limit: 10, kind: "movie", search: "Naruto")
)

// Custom query
let custom = GraphQLQuery(
    query: """
    query {
      animes(limit: 5, order: ranked) {
        id
        name
        score
      }
    }
    """
)
let result: MyCustomResponse = try await client.graphQL.query(custom)
```

### Image URLs

```swift
let anime = try await client.anime.getAnime(id: 1)

let original  = anime.image.fullURL(size: .original)
let preview   = anime.image.fullURL(size: .preview)
let thumbnail = anime.image.fullURL(size: .x96)
```

### Error Handling

```swift
do {
    let anime = try await client.anime.getAnime(id: 999_999_999)
} catch ShikimoriError.notFound {
    print("Not found")
} catch ShikimoriError.rateLimitExceeded {
    print("Too many requests — slow down")
} catch ShikimoriError.unauthorized {
    print("Invalid credentials")
} catch ShikimoriError.networkError(let underlying) {
    print("Network error: \(underlying)")
} catch {
    print("Unexpected error: \(error)")
}
```

### Authentication (OAuth2)

```swift
let client = ShikimoriClient(configuration: ShikimoriConfiguration(
    userAgent: "MyAnimeApp/1.0",
    clientId: "your_client_id",
    clientSecret: "your_client_secret",
    accessToken: "user_access_token"
))
```

## Rate Limiting

ShikimoriKit automatically enforces Shikimori's API limits:

- **5 requests per second**
- **90 requests per minute**

If either limit is reached the library suspends the current async task and retries — no extra work needed on your side.

## API Reference

Full API documentation is available at:

- [REST API](https://shikimori.one/api/doc)
- [OAuth2](https://shikimori.one/oauth)

## License

ShikimoriKit is released under the MIT License. See [LICENSE](LICENSE) for details.