import Foundation

struct GetItemsUseCase: Sendable {
    private let repository: ItemRepository

    init(repository: ItemRepository) {
        self.repository = repository
    }

    func execute() async throws -> [Item] {
        try await repository.getItems()
    }
}
