import SwiftUI

/// Card container with consistent padding and shadow.
struct CardView<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .padding(AppSpacing.md)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: AppRadius.md))
    }
}

#Preview {
    CardView {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            Text("Hello")
                .font(AppTypography.headline)
            Text("হ্যালো")
                .font(AppTypography.body)
        }
    }
    .padding()
}
