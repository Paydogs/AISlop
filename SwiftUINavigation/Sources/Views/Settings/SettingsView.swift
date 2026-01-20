import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var settingsStore: SettingsStore
    @ObservedObject private var localizationManager = LocalizationManager.shared
    
    var body: some View {
        NavigationStack {
            Form {
                // MARK: - Appearance Section
                Section {
                    Picker(
                        NSLocalizedString("settings.appearance.mode", bundle: localizationManager.bundle, comment: ""),
                        selection: colorSchemeModeBinding
                    ) {
                        ForEach(ColorSchemeMode.allCases, id: \.self) { mode in
                            Text(localizedModeName(mode))
                                .tag(mode)
                        }
                    }
                    .pickerStyle(.segmented)
                } header: {
                    Text(NSLocalizedString("settings.appearance.title", bundle: localizationManager.bundle, comment: ""))
                }
                
                // MARK: - Language Section
                Section {
                    Picker(
                        NSLocalizedString("settings.language.select", bundle: localizationManager.bundle, comment: ""),
                        selection: languageBinding
                    ) {
                        ForEach(AppLanguage.allCases, id: \.self) { language in
                            Text(language.displayName)
                                .tag(language)
                        }
                    }
                } header: {
                    Text(NSLocalizedString("settings.language.title", bundle: localizationManager.bundle, comment: ""))
                }
            }
            .navigationTitle(NSLocalizedString("settings.title", bundle: localizationManager.bundle, comment: ""))
        }
    }
    
    // MARK: - Bindings
    
    private var colorSchemeModeBinding: Binding<ColorSchemeMode> {
        Binding(
            get: { settingsStore.state.colorSchemeMode },
            set: { newValue in
                Task {
                    await settingsStore.dispatch(.setColorSchemeMode(newValue))
                }
            }
        )
    }
    
    private var languageBinding: Binding<AppLanguage> {
        Binding(
            get: { settingsStore.state.language },
            set: { newValue in
                Task {
                    await settingsStore.dispatch(.setLanguage(newValue))
                }
            }
        )
    }
    
    // MARK: - Helpers
    
    private func localizedModeName(_ mode: ColorSchemeMode) -> String {
        switch mode {
        case .light:
            return NSLocalizedString("settings.appearance.light", bundle: localizationManager.bundle, comment: "")
        case .dark:
            return NSLocalizedString("settings.appearance.dark", bundle: localizationManager.bundle, comment: "")
        case .auto:
            return NSLocalizedString("settings.appearance.auto", bundle: localizationManager.bundle, comment: "")
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(SettingsStore())
}
