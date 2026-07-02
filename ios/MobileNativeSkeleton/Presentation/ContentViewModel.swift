import Foundation

@MainActor
@Observable
final class ContentViewModel {
    enum State: Equatable {
        case loading
        case loaded([Item])
        case error(String)
    }

    private(set) var state: State = .loading
    private let getItemsUseCase: GetItemsUseCase

    init(getItemsUseCase: GetItemsUseCase) {
        self.getItemsUseCase = getItemsUseCase
    }

    func load() async {
        do {
            let items = try await getItemsUseCase.execute()
            state = .loaded(items)
        } catch {
            state = .error(error.localizedDescription)
        }
    }
}
