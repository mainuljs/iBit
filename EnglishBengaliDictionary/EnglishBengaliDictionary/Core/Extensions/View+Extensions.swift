import SwiftUI

extension View {
    /// Applies standard horizontal padding used across screens.
    func screenPadding() -> some View {
        padding(.horizontal, AppSpacing.md)
    }

    /// Hides the view when condition is true without removing layout space.
    @ViewBuilder
    func isHidden(_ hidden: Bool) -> some View {
        if hidden {
            self.opacity(0)
        } else {
            self
        }
    }
}

extension String {
    var trimmed: String {
        trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var isNotEmpty: Bool {
        !isEmpty
    }
}

extension Collection {
    var isNotEmpty: Bool {
        !isEmpty
    }
}
