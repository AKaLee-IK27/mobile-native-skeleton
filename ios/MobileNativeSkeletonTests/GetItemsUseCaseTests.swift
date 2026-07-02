import XCTest
@testable import MobileNativeSkeleton

final class GetItemsUseCaseTests: XCTestCase {
    func testExecuteReturnsItems() async throws {
        let expected = [
            Item(id: "1", title: "A", subtitle: "a"),
            Item(id: "2", title: "B", subtitle: "b")
        ]
        let useCase = GetItemsUseCase(repository: MockItemRepository(items: expected))
        let result = try await useCase.execute()
        XCTAssertEqual(result, expected)
    }

    func testDefaultRepositoryFallsBackToLocal() async throws {
        let local = LocalItemDataSource()
        let remote = FailingRemoteItemDataSource()
        let repository = DefaultItemRepository(local: local, remote: remote)

        try await local.saveItems([Item(id: "1", title: "Cached", subtitle: "cached")])

        let result = try await repository.getItems()
        XCTAssertEqual(result.first?.title, "Cached")
    }
}

struct FailingRemoteItemDataSource: RemoteItemDataSourceProtocol {
    func fetchItems() async throws -> [Item] {
        throw URLError(.notConnectedToInternet)
    }
}
