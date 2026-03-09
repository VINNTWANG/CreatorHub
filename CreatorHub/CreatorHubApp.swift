import SwiftUI

@main
struct CreatorHubApp: App {
    @StateObject private var themeManager = ThemeManager()
    @StateObject private var toastManager = ToastManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(themeManager)
                .environmentObject(toastManager)
                .preferredColorScheme(themeManager.isDarkMode ? .dark : .light)
        }
    }
}
