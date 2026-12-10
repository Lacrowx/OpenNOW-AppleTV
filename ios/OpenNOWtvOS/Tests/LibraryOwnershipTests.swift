import XCTest
@testable import OpenNOWiOS

/// Ports upstream's Steam ownership resync tests (kief5555/ios 28ee81bd) onto `LibraryOwnership`.
final class LibraryOwnershipTests: XCTestCase {
    private func option(_ store: String, _ appId: String, _ status: String?) -> GameLaunchOption {
        GameLaunchOption(storefront: store, appId: appId, supportedControls: [], libraryStatus: status)
    }

    private func game(_ title: String, _ options: [GameLaunchOption]) -> CloudGame {
        CloudGame(id: title, title: title, genre: "Action", platform: "STEAM", icon: "", imageUrl: nil,
                  launchAppId: nil, launchOptions: options, uuid: nil, summary: nil, longDescription: nil,
                  publisher: nil, developer: nil, releaseDate: nil, featureLabels: nil, tags: nil,
                  stores: nil, playType: nil, membershipTierLabel: nil, catalogSectionId: nil,
                  catalogSectionTitle: nil, contentRatings: nil)
    }

    private func connector(syncState: String?, syncDate: String?, syncSupported: Bool? = nil,
                           store: String = "STEAM", linked: Bool = true) -> AccountConnector {
        AccountConnector(store: store, label: "Steam", supported: true, required: false,
                         userDisplayName: nil, userIdentifier: nil, expiresInSeconds: nil, syncedGameCount: nil,
                         syncState: syncState, syncDate: syncDate, librarySyncSupported: syncSupported,
                         hasLinkedStoreEntry: linked)
    }

    func testFreshLibraryMarksOnlyTheOwnedVariantInTheCatalog() {
        let steam = option("STEAM", "2", "NOT_OWNED")
        let otherSteam = option("STEAM", "3", "NOT_OWNED")
        let epic = option("EPIC", "4", "MANUAL")
        let catalogGame = game("Purchased game", [steam, otherSteam, epic])
        var syncedSteam = steam
        syncedSteam.libraryStatus = "PLATFORM_SYNC"
        let purchased = game("Purchased game", [syncedSteam])

        let catalog = LibraryOwnership.applying(from: [purchased], to: [catalogGame])
        XCTAssertEqual(catalog.first?.launchOptions, [syncedSteam, otherSteam, epic])
        XCTAssertEqual(LibraryOwnership.applying(from: [], to: [catalogGame]), [catalogGame],
                       "Without a finished store sync, a missing title revokes nothing")
    }

    func testFreshExplicitStatusWinsOverCachedOwnershipOnlyWhenAsked() {
        let cached = game("Game", [option("STEAM", "2", "PLATFORM_SYNC")])
        let fresh = game("Game", [option("STEAM", "2", nil)])
        XCTAssertEqual(fresh.fillingMissingMetadata(from: cached).launchOptions.first?.libraryStatus, "PLATFORM_SYNC")
        XCTAssertNil(fresh.fillingMissingMetadata(from: cached, preservingLibraryStatus: false)
            .launchOptions.first?.libraryStatus)
    }

    func testCompletedSteamSyncRevokesOnlyMissingSteamPlatformOwnership() {
        let removed = option("STEAM", "2", "PLATFORM_SYNC")
        let manual = option("STEAM", "3", "MANUAL")
        let epic = option("EPIC", "4", "PLATFORM_SYNC")
        let unowned = option("STEAM", "5", "NOT_OWNED")
        let catalogGame = game("Multiple storefronts", [removed, manual, epic, unowned])
        var purchased = unowned
        purchased.libraryStatus = "PLATFORM_SYNC"
        let fetched = game("Multiple storefronts", [purchased])
        let synced = fetched.fillingMissingMetadata(from: catalogGame, preservingLibraryStatus: false)

        let prepared = LibraryOwnership.preparingSyncedLibrary(
            [synced], fetched: [fetched], catalog: [catalogGame], syncedStore: "steam")
        var noLongerOwned = removed
        noLongerOwned.libraryStatus = "NOT_OWNED"
        XCTAssertEqual(prepared.catalog.first?.launchOptions, [noLongerOwned, manual, epic, purchased])
        XCTAssertEqual(prepared.visible.first?.launchOptions, [purchased, noLongerOwned, manual, epic])
    }

    func testPendingSteamSyncAddsNewTitlesWithoutRevokingOwnership() {
        let owned = option("STEAM", "2", "PLATFORM_SYNC")
        let cached = game("Existing game", [owned])
        let newGame = game("Newly cataloged game", [option("STEAM", "3", "PLATFORM_SYNC")])

        let prepared = LibraryOwnership.preparingSyncedLibrary(
            [newGame, newGame], fetched: [newGame, newGame], catalog: [cached], syncedStore: nil)
        XCTAssertEqual(prepared.catalog.map(\.title), [cached.title, newGame.title])
        XCTAssertEqual(prepared.catalog.first?.launchOptions, [owned])
    }

    func testLibrarySyncFinishesOnlyWithANewerSuccessfulSync() {
        let baseline = connector(syncState: "SYNC_SUCCESS", syncDate: "2026-12-01T10:00:00Z")
        XCTAssertFalse(baseline.librarySyncFinished(since: baseline))
        XCTAssertTrue(connector(syncState: "SYNC_SUCCESS", syncDate: "2026-12-01T10:00:05.123Z")
            .librarySyncFinished(since: baseline))
        XCTAssertFalse(connector(syncState: "SYNC_IN_PROGRESS", syncDate: "2026-12-02T10:00:00Z")
            .librarySyncFinished(since: baseline))
        XCTAssertTrue(connector(syncState: "SYNC_SUCCESS", syncDate: "2026-12-02T10:00:00Z")
            .librarySyncFinished(since: connector(syncState: nil, syncDate: nil)))
    }

    func testOnlyLinkedStoresThatSupportSyncingOfferIt() {
        XCTAssertTrue(connector(syncState: nil, syncDate: nil).canSyncLibrary, "Steam syncs when NVIDIA does not say")
        XCTAssertFalse(connector(syncState: nil, syncDate: nil, syncSupported: false).canSyncLibrary)
        XCTAssertFalse(connector(syncState: nil, syncDate: nil, store: "EPIC").canSyncLibrary)
        XCTAssertTrue(connector(syncState: nil, syncDate: nil, syncSupported: true, store: "EPIC").canSyncLibrary)
        XCTAssertFalse(connector(syncState: nil, syncDate: nil, linked: false).canSyncLibrary)
    }
}
