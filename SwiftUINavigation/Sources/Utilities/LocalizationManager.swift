import Foundation
import SwiftUI

// MARK: - Localization Manager

/// Manages runtime language switching for the app
public final class LocalizationManager: ObservableObject {
    public static let shared = LocalizationManager()
    
    @Published public private(set) var currentLanguage: String
    @Published public private(set) var bundle: Bundle
    
    private init() {
        let savedLanguage = UserDefaults.standard.string(forKey: "app.language") ?? "en"
        self.currentLanguage = savedLanguage
        self.bundle = LocalizationManager.bundle(for: savedLanguage)
    }
    
    /// Set the app language
    public func setLanguage(_ languageCode: String) {
        guard currentLanguage != languageCode else { return }
        
        currentLanguage = languageCode
        bundle = LocalizationManager.bundle(for: languageCode)
        
        // Post notification for views that need to refresh
        NotificationCenter.default.post(
            name: .languageDidChange,
            object: nil,
            userInfo: ["language": languageCode]
        )
    }
    
    private static func bundle(for languageCode: String) -> Bundle {
        guard let path = Bundle.main.path(forResource: languageCode, ofType: "lproj"),
              let bundle = Bundle(path: path) else {
            return Bundle.main
        }
        return bundle
    }
}

// MARK: - Notification Name Extension

public extension Notification.Name {
    static let languageDidChange = Notification.Name("languageDidChange")
}

// MARK: - Localized String Helper

/// A property wrapper for localized strings that updates with language changes
@propertyWrapper
public struct Localized: DynamicProperty {
    @ObservedObject private var manager = LocalizationManager.shared
    private let key: String
    
    public init(_ key: String) {
        self.key = key
    }
    
    public var wrappedValue: String {
        NSLocalizedString(key, bundle: manager.bundle, comment: "")
    }
}

// MARK: - String Extension

public extension String {
    /// Returns a localized version of the string using the current app language
    var localized: String {
        NSLocalizedString(self, bundle: LocalizationManager.shared.bundle, comment: "")
    }
    
    /// Returns a localized version with format arguments
    func localized(with arguments: CVarArg...) -> String {
        String(format: localized, arguments: arguments)
    }
}

// MARK: - LocalizedText View

/// A SwiftUI view that displays localized text and updates when language changes
public struct LocalizedText: View {
    @ObservedObject private var manager = LocalizationManager.shared
    private let key: String
    
    public init(_ key: String) {
        self.key = key
    }
    
    public var body: some View {
        Text(NSLocalizedString(key, bundle: manager.bundle, comment: ""))
    }
}
