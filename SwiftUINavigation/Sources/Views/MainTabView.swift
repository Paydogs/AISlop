import SwiftUI

struct MainTabView: View {
    @EnvironmentObject private var settingsStore: SettingsStore
    @ObservedObject private var localizationManager = LocalizationManager.shared
    
    var body: some View {
        TabView {
            DashboardView()
                .tabItem {
                    Label(
                        NSLocalizedString("tab.dashboard", bundle: localizationManager.bundle, comment: ""),
                        systemImage: "square.grid.2x2"
                    )
                }
            
            SettingsView()
                .tabItem {
                    Label(
                        NSLocalizedString("tab.settings", bundle: localizationManager.bundle, comment: ""),
                        systemImage: "gear"
                    )
                }
        }
    }
}

#Preview {
    MainTabView()
        .environmentObject(SettingsStore())
}
