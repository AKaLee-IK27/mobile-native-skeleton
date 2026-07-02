import Foundation

protocol RemoteItemDataSourceProtocol: Sendable {
    func fetchItems() async throws -> [Item]
}

actor RemoteItemDataSource: RemoteItemDataSourceProtocol {
    func fetchItems() async throws -> [Item] {
        // Replace with real URLSession-based network call.
        return [
            Item(id: "1", title: "First", subtitle: "From remote"),
            Item(id: "2", title: "Second", subtitle: "From remote")
        ]
    }
}
