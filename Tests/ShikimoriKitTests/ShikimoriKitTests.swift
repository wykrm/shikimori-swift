import XCTest
@testable import ShikimoriKit

final class ShikimoriKitTests: XCTestCase {
    var client: ShikimoriClient!

    override func setUp() {
        super.setUp()
        client = ShikimoriClient(userAgent: "ShikimoriKitTests/1.0")
    }

    override func tearDown() {
        client = nil
        super.tearDown()
    }

    // MARK: - Configuration Tests

    func testClientInitialization() {
        XCTAssertNotNil(client)
        XCTAssertEqual(client.configuration.userAgent, "ShikimoriKitTests/1.0")
    }

    func testDefaultConfiguration() {
        let defaultConfig = ShikimoriConfiguration.default
        XCTAssertEqual(defaultConfig.baseURL, "https://shikimori.one")
        XCTAssertEqual(defaultConfig.userAgent, "ShikimoriKit/1.0")
    }

    // MARK: - Enum Tests

    func testAnimeKind() {
        XCTAssertEqual(AnimeKind.tv.rawValue, "tv")
        XCTAssertEqual(AnimeKind.movie.rawValue, "movie")
        XCTAssertEqual(AnimeKind.tv13.rawValue, "tv_13")
    }

    func testAnimeStatus() {
        XCTAssertEqual(AnimeStatus.anons.displayName, "Announced")
        XCTAssertEqual(AnimeStatus.ongoing.displayName, "Ongoing")
        XCTAssertEqual(AnimeStatus.released.displayName, "Released")
    }

    func testAnimeRating() {
        XCTAssertEqual(AnimeRating.g.rawValue, "g")
        XCTAssertEqual(AnimeRating.pg13.rawValue, "pg_13")
    }

    // MARK: - Model Tests

    func testAnimeModel() {
        let image = AnimeImage(
            original: "/original.jpg",
            preview: "/preview.jpg",
            x96: "/x96.jpg",
            x48: "/x48.jpg"
        )

        let anime = Anime(
            id: 1,
            name: "Test Anime",
            russian: "Тестовое Аниме",
            kind: .tv,
            status: .released,
            url: "/animes/1",
            image: image
        )

        XCTAssertEqual(anime.id, 1)
        XCTAssertEqual(anime.name, "Test Anime")
        XCTAssertEqual(anime.kind, .tv)
    }

    func testCharacterModel() {
        let image = CharacterImage(
            original: "/original.jpg",
            preview: "/preview.jpg",
            x96: "/x96.jpg",
            x48: "/x48.jpg"
        )

        let character = Character(
            id: 1,
            name: "Test Character",
            russian: "Тестовый персонаж",
            image: image,
            url: "/characters/1"
        )

        XCTAssertEqual(character.id, 1)
        XCTAssertEqual(character.name, "Test Character")
    }

    // MARK: - URL Helper Tests

    func testImageURLBuilder() {
        let image = AnimeImage(
            original: "/system/animes/original/1.jpg",
            preview: "/system/animes/preview/1.jpg",
            x96: "/system/animes/x96/1.jpg",
            x48: "/system/animes/x48/1.jpg"
        )

        let originalURL = image.fullURL(size: .original)
        XCTAssertEqual(originalURL, "https://shikimori.one/system/animes/original/1.jpg")

        let previewURL = image.fullURL(size: .preview)
        XCTAssertEqual(previewURL, "https://shikimori.one/system/animes/preview/1.jpg")
    }

    // MARK: - GraphQL Query Tests

    func testGraphQLQueryBuilder() {
        let query = GraphQLQuery.animes(page: 1, limit: 20, kind: "movie")
        XCTAssertNotNil(query.query)
        XCTAssertNotNil(query.variables)
        XCTAssertEqual(query.variables?["page"] as? Int, 1)
        XCTAssertEqual(query.variables?["limit"] as? Int, 20)
        XCTAssertEqual(query.variables?["kind"] as? String, "movie")
    }

    // MARK: - Live API Tests (commented out by default)

    /*
    func testGetAnimeList() async throws {
        let animes = try await client.anime.getAnimes(
            page: 1,
            limit: 5,
            order: .ranked
        )
        XCTAssertFalse(animes.isEmpty)
        XCTAssertLessThanOrEqual(animes.count, 5)
    }

    func testGetAnimeDetail() async throws {
        // Cowboy Bebop ID
        let anime = try await client.anime.getAnime(id: 1)
        XCTAssertEqual(anime.id, 1)
        XCTAssertEqual(anime.name, "Cowboy Bebop")
    }

    func testSearchAnime() async throws {
        let results = try await client.searchAnime(query: "Bebop", limit: 5)
        XCTAssertFalse(results.isEmpty)
    }

    func testGetCharacterList() async throws {
        let characters = try await client.character.getCharacters(
            page: 1,
            limit: 5
        )
        XCTAssertFalse(characters.isEmpty)
    }

    func testGetCharacterDetail() async throws {
        // Spike Spiegel ID
        let character = try await client.character.getCharacter(id: 1)
        XCTAssertEqual(character.id, 1)
        XCTAssertTrue(character.name.contains("Spike"))
    }
    */
}
