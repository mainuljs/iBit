import SwiftUI

@main
struct EnglishBengaliDictionaryApp: App {
    @StateObject private var appRouter = AppRouter()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appRouter)
                .appTheme()
        }
    }
}
