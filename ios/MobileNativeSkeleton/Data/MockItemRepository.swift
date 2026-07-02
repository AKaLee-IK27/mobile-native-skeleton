import Foundation

struct MockItemRepository: ItemRepository {
    private let items: [Item]

    init(items: [Item]) {
        self.items = items
    }

    func getItems() async throws -> [Item] {
        items
    }
}
