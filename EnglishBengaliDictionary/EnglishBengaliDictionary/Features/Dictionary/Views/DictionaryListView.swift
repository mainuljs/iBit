import SwiftUI

struct DictionaryListView: View {
    @EnvironmentObject private var router: AppRouter
    @StateObject private var viewModel = DictionaryViewModel()

    var body: some View {
        Group {
            if viewModel.isLoading {
                LoadingView(message: "Loading dictionary...")
            } else if let error = viewModel.errorMessage {
                ErrorView(message: error) {
                    Task { await viewModel.loadEntries() }
                }
            } else if viewModel.filteredEntries.isEmpty {
                emptyContent
            } else {
                listContent
            }
        }
        .navigationTitle(AppConfiguration.appName)
        .searchable(text: $viewModel.searchText, prompt: "Search English or Bengali")
        .task {
            await viewModel.loadEntries()
        }
    }

    private var emptyContent: some View {
        EmptyStateView(
            icon: "character.book.closed",
            title: viewModel.searchText.isEmpty ? "No Words Yet" : "No Results",
            message: viewModel.searchText.isEmpty
                ? "Dictionary data could not be displayed."
                : "No words match \"\(viewModel.searchText)\"."
        )
    }

    private var listContent: some View {
        List {
            ForEach(viewModel.groupedEntries, id: \.letter) { group in
                Section(group.letter) {
                    ForEach(group.entries) { entry in
                        Button {
                            router.navigate(to: .wordDetail(entry))
                        } label: {
                            DictionaryRowView(entry: entry)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
    }
}

#Preview {
    NavigationStack {
        DictionaryListView()
            .environmentObject(AppRouter())
    }
}
