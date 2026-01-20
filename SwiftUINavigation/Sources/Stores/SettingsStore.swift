import Foundation
import SwiftUI

// MARK: - Color Scheme Mode

public enum ColorSchemeMode: String, CaseIterable, Codable {
    case light
    case dark
    case auto
    
    public var displayName: String {
        switch self {
        case .light: return String(localized: "settings.appearance.light")
        case .dark: return String(localized: "settings.appearance.dark")
        case .auto: return String(localized: "settings.appearance.auto")
        }
    }
    
    public var colorScheme: ColorScheme? {
        switch self {
        case .light: return .light
        case .dark: return .dark
        case .auto: return nil
        }
    }
}

// MARK: - App Language

public enum AppLanguage: String, CaseIterable, Codable {
    case english = "en"
    case hungarian = "hu"
    
    public var displayName: String {
        switch self {
        case .english: return "English"
        case .hungarian: return "Magyar"
        }
    }
}

// MARK: - Settings State

public struct SettingsState: Equatable {
    public var colorSchemeMode: ColorSchemeMode
    public var language: AppLanguage
    
    public init(
        colorSchemeMode: ColorSchemeMode = .auto,
        language: AppLanguage = .english
    ) {
        self.colorSchemeMode = colorSchemeMode
        self.language = language
    }
}

// MARK: - Settings Actions

public enum SettingsAction {
    case setColorSchemeMode(ColorSchemeMode)
    case setLanguage(AppLanguage)
    case loadFromStorage
}

// MARK: - Settings Store

@MainActor
public final class SettingsStore: BaseStore<SettingsState, SettingsAction> {
    
    private static let colorSchemeKey = "app.colorSchemeMode"
    private static let languageKey = "app.language"
    
    public init() {
        super.init(
            initialState: SettingsState(),
            reducer: SettingsStore.reduce
        )
        
        // Add persistence middleware
        addMiddleware { [weak self] action, state in
            switch action {
            case .setColorSchemeMode(let mode):
                UserDefaults.standard.set(mode.rawValue, forKey: SettingsStore.colorSchemeKey)
            case .setLanguage(let language):
                UserDefaults.standard.set(language.rawValue, forKey: SettingsStore.languageKey)
                await self?.updateAppLanguage(language)
            case .loadFromStorage:
                break
            }
            return action
        }
        
        // Load initial state from storage
        Task {
            await dispatch(.loadFromStorage)
        }
    }
    
    private static func reduce(state: SettingsState, action: SettingsAction) -> SettingsState {
        var newState = state
        
        switch action {
        case .setColorSchemeMode(let mode):
            newState.colorSchemeMode = mode
            
        case .setLanguage(let language):
            newState.language = language
            
        case .loadFromStorage:
            if let modeRaw = UserDefaults.standard.string(forKey: colorSchemeKey),
               let mode = ColorSchemeMode(rawValue: modeRaw) {
                newState.colorSchemeMode = mode
            }
            if let langRaw = UserDefaults.standard.string(forKey: languageKey),
               let language = AppLanguage(rawValue: langRaw) {
                newState.language = language
            }
        }
        
        return newState
    }
    
    private func updateAppLanguage(_ language: AppLanguage) async {
        LocalizationManager.shared.setLanguage(language.rawValue)
    }
}
