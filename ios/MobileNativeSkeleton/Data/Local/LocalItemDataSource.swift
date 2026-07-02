import Foundation

protocol LocalItemDataSourceProtocol: Sendable {
    func getItems() async throws -> [Item]
    func saveItems(_ items: [Item]) async
}

actor LocalItemDataSource: LocalItemDataSourceProtocol {
    private var items: [Item] = []

    func getItems() async throws -> [Item] {
        guard !items.isEmpty else {
            throw LocalError.noCache
        }
        return items
    }

    func saveItems(_ newItems: [Item]) async {
        items = newItems
    }
}

enum LocalError: Error {
    case noCache
}
