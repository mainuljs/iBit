import SwiftUI

/// Semantic color palette. Customize per app brand.
enum AppColors {
    static let primary = Color("Primary", bundle: .main)
    static let secondary = Color("Secondary", bundle: .main)
    static let background = Color("Background", bundle: .main)
    static let surface = Color("Surface", bundle: .main)
    static let textPrimary = Color.primary
    static let textSecondary = Color.secondary
    static let accent = Color.accentColor
    static let error = Color.red
    static let success = Color.green
}

/// Typography scale for consistent text styling.
enum AppTypography {
    static let largeTitle = Font.largeTitle.weight(.bold)
    static let title = Font.title2.weight(.semibold)
    static let headline = Font.headline
    static let body = Font.body
    static let callout = Font.callout
    static let caption = Font.caption
    static let footnote = Font.footnote
}

/// Spacing and layout constants.
enum AppSpacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
    static let xl: CGFloat = 32
}

/// Corner radius presets.
enum AppRadius {
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let pill: CGFloat = 999
}

/// Applies global theme modifiers. Attach at the app root.
struct AppThemeModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .tint(AppColors.accent)
    }
}

extension View {
    func appTheme() -> some View {
        modifier(AppThemeModifier())
    }
}
