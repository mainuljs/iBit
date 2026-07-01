import SwiftUI

/// Central navigation state manager. Reuse across features.
@MainActor
final class AppRouter: ObservableObject {
    @Published var path = NavigationPath()

    func navigate<T: Hashable>(to destination: T) {
        path.append(destination)
    }

    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func popToRoot() {
        path = NavigationPath()
    }
}
