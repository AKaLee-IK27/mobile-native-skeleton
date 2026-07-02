import Foundation

protocol ItemRepository: Sendable {
    func getItems() async throws -> [Item]
}
