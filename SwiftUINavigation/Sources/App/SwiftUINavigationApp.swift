import SwiftUI

@main
struct SwiftUINavigationApp: App {
    @StateObject private var settingsStore = SettingsStore()
    @ObservedObject private var localizationManager = LocalizationManager.shared
    
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(settingsStore)
                .preferredColorScheme(settingsStore.state.colorSchemeMode.colorScheme)
                .environment(\.locale, Locale(identifier: localizationManager.currentLanguage))
                .id(localizationManager.currentLanguage) // Force view refresh on language change
        }
    }
}
