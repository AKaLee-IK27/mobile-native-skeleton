import SwiftUI

struct ContentView: View {
    @State private var viewModel: ContentViewModel

    init(viewModel: ContentViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {
                case .loading:
                    ProgressView()
                case .loaded(let items):
                    List(items) { item in
                        ItemRow(item: item)
                    }
                case .error(let message):
                    Text(message)
                        .foregroundStyle(.red)
                }
            }
            .navigationTitle("Items")
        }
        .task {
            await viewModel.load()
        }
    }
}

struct ItemRow: View {
    let item: Item

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(item.title)
                .font(.headline)
            Text(item.subtitle)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}

#if DEBUG
#Preview {
    ContentView(
        viewModel: ContentViewModel(
            getItemsUseCase: GetItemsUseCase(
                repository: MockItemRepository(items: [
                    Item(id: "1", title: "First", subtitle: "Subtitle 1"),
                    Item(id: "2", title: "Second", subtitle: "Subtitle 2")
                ])
            )
        )
    )
}
#endif
