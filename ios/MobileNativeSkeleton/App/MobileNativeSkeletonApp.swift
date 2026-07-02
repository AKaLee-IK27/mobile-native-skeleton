import SwiftUI

@main
struct MobileNativeSkeletonApp: App {
    private let compositionRoot = CompositionRoot()

    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: compositionRoot.makeContentViewModel())
        }
    }
}

// MARK: - Composition Root

/// Central place to wire dependencies. Keep this file small and delegate to
/// platform-specific factories when the graph grows.
@MainActor
final class CompositionRoot {
    private let itemRepository: ItemRepository = {
        let localDataSource = LocalItemDataSource()
        let remoteDataSource = RemoteItemDataSource()
        return DefaultItemRepository(local: localDataSource, remote: remoteDataSource)
    }()

    func makeContentViewModel() -> ContentViewModel {
        ContentViewModel(getItemsUseCase: GetItemsUseCase(repository: itemRepository))
    }
}
