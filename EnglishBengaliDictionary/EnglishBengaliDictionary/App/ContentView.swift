import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var router: AppRouter

    var body: some View {
        NavigationStack(path: $router.path) {
            DictionaryListView()
                .navigationDestination(for: AppDestination.self) { destination in
                    switch destination {
                    case .wordDetail(let entry):
                        WordDetailView(entry: entry)
                    }
                }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AppRouter())
}
