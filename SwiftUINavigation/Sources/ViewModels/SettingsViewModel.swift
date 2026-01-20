import SwiftUI

@MainActor
final class SettingsViewModel: ObservableObject {
    private let store: SettingsStore
    
    init(store: SettingsStore) {
        self.store = store
    }
    
    var colorSchemeMode: ColorSchemeMode {
        store.state.colorSchemeMode
    }
    
    var language: AppLanguage {
        store.state.language
    }
    
    func setColorSchemeMode(_ mode: ColorSchemeMode) {
        Task {
            await store.dispatch(.setColorSchemeMode(mode))
        }
    }
    
    func setLanguage(_ language: AppLanguage) {
        Task {
            await store.dispatch(.setLanguage(language))
        }
    }
}
