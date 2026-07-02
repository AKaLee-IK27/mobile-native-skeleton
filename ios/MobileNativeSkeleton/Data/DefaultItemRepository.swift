import Foundation

actor DefaultItemRepository: ItemRepository {
    private let local: LocalItemDataSourceProtocol
    private let remote: RemoteItemDataSourceProtocol

    init(local: LocalItemDataSourceProtocol, remote: RemoteItemDataSourceProtocol) {
        self.local = local
        self.remote = remote
    }

    func getItems() async throws -> [Item] {
        do {
            let remoteItems = try await remote.fetchItems()
            await local.saveItems(remoteItems)
            return remoteItems
        } catch {
            // Offline-first: fall back to local cache
            return try await local.getItems()
        }
    }
}
