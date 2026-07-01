import Foundation

/// Central configuration for the app. Override values per project.
enum AppConfiguration {
    static let appName = "English–Bengali Dictionary"
    static let appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    static let buildNumber = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
    static let minimumIOSVersion = "17.0"
    static let supportsDarkMode = true
}
