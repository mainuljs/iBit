import Foundation

/// Base view model with common loading and error state handling.
@MainActor
class BaseViewModel: ObservableObject {
    @Published var isLoading = false
    @Published var errorMessage: String?

    func setLoading(_ loading: Bool) {
        isLoading = loading
        if loading {
            errorMessage = nil
        }
    }

    func setError(_ message: String?) {
        errorMessage = message
        isLoading = false
    }

    func clearError() {
        errorMessage = nil
    }
}
