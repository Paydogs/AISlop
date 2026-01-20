// swiftlint:disable:this file_name
// swiftlint:disable all
// swift-format-ignore-file
// swiftformat:disable all
// Generated using tuist — https://github.com/tuist/tuist

import Foundation

// swiftlint:disable superfluous_disable_command file_length implicit_return

// MARK: - Strings

// swiftlint:disable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:disable nesting type_body_length type_name
public enum SwiftUINavigationStrings: Sendable {

  public enum Common: Sendable {
  /// Back
    public static let back = SwiftUINavigationStrings.tr("Localizable", "common.back")
    /// Cancel
    public static let cancel = SwiftUINavigationStrings.tr("Localizable", "common.cancel")
    /// Done
    public static let done = SwiftUINavigationStrings.tr("Localizable", "common.done")
    /// Next
    public static let next = SwiftUINavigationStrings.tr("Localizable", "common.next")
  }

  public enum Dashboard: Sendable {
  /// Dashboard
    public static let title = SwiftUINavigationStrings.tr("Localizable", "dashboard.title")

    public enum Flow: Sendable {
    /// Onboarding Flow
      public static let onboarding = SwiftUINavigationStrings.tr("Localizable", "dashboard.flow.onboarding")
      /// Purchase Flow
      public static let purchase = SwiftUINavigationStrings.tr("Localizable", "dashboard.flow.purchase")

      public enum Onboarding: Sendable {
      /// Complete your profile setup
        public static let description = SwiftUINavigationStrings.tr("Localizable", "dashboard.flow.onboarding.description")
      }

      public enum Purchase: Sendable {
      /// Browse and buy products
        public static let description = SwiftUINavigationStrings.tr("Localizable", "dashboard.flow.purchase.description")
      }
    }

    public enum Flows: Sendable {
    /// Available Flows
      public static let title = SwiftUINavigationStrings.tr("Localizable", "dashboard.flows.title")
    }
  }

  public enum Onboarding: Sendable {

    public enum Complete: Sendable {
    /// Finish
      public static let finish = SwiftUINavigationStrings.tr("Localizable", "onboarding.complete.finish")
      /// You're ready to start
      public static let subtitle = SwiftUINavigationStrings.tr("Localizable", "onboarding.complete.subtitle")
      /// All Done!
      public static let title = SwiftUINavigationStrings.tr("Localizable", "onboarding.complete.title")
    }

    public enum Preferences: Sendable {
    /// Continue
      public static let `continue` = SwiftUINavigationStrings.tr("Localizable", "onboarding.preferences.continue")
      /// Enable Notifications
      public static let notifications = SwiftUINavigationStrings.tr("Localizable", "onboarding.preferences.notifications")
      /// Customize your experience
      public static let subtitle = SwiftUINavigationStrings.tr("Localizable", "onboarding.preferences.subtitle")
      /// Preferences
      public static let title = SwiftUINavigationStrings.tr("Localizable", "onboarding.preferences.title")
    }

    public enum Profile: Sendable {
    /// Continue
      public static let `continue` = SwiftUINavigationStrings.tr("Localizable", "onboarding.profile.continue")
      /// Your Name
      public static let name = SwiftUINavigationStrings.tr("Localizable", "onboarding.profile.name")
      /// Tell us about yourself
      public static let subtitle = SwiftUINavigationStrings.tr("Localizable", "onboarding.profile.subtitle")
      /// Create Profile
      public static let title = SwiftUINavigationStrings.tr("Localizable", "onboarding.profile.title")
    }

    public enum Welcome: Sendable {
    /// Get Started
      public static let `continue` = SwiftUINavigationStrings.tr("Localizable", "onboarding.welcome.continue")
      /// Let's get you started
      public static let subtitle = SwiftUINavigationStrings.tr("Localizable", "onboarding.welcome.subtitle")
      /// Welcome!
      public static let title = SwiftUINavigationStrings.tr("Localizable", "onboarding.welcome.title")
    }
  }

  public enum Purchase: Sendable {

    public enum Cart: Sendable {
    /// Proceed to Checkout
      public static let checkout = SwiftUINavigationStrings.tr("Localizable", "purchase.cart.checkout")
      /// Selected Item
      public static let item = SwiftUINavigationStrings.tr("Localizable", "purchase.cart.item")
      /// Review your selection
      public static let subtitle = SwiftUINavigationStrings.tr("Localizable", "purchase.cart.subtitle")
      /// Your Cart
      public static let title = SwiftUINavigationStrings.tr("Localizable", "purchase.cart.title")
    }

    public enum Checkout: Sendable {
    /// Complete Purchase
      public static let complete = SwiftUINavigationStrings.tr("Localizable", "purchase.checkout.complete")
      /// Complete your purchase
      public static let subtitle = SwiftUINavigationStrings.tr("Localizable", "purchase.checkout.subtitle")
      /// Purchase Complete!
      public static let success = SwiftUINavigationStrings.tr("Localizable", "purchase.checkout.success")
      /// Checkout
      public static let title = SwiftUINavigationStrings.tr("Localizable", "purchase.checkout.title")
    }

    public enum Product: Sendable {
    /// Select
      public static let select = SwiftUINavigationStrings.tr("Localizable", "purchase.product.select")
      /// Choose a product
      public static let subtitle = SwiftUINavigationStrings.tr("Localizable", "purchase.product.subtitle")
      /// Products
      public static let title = SwiftUINavigationStrings.tr("Localizable", "purchase.product.title")
    }
  }

  public enum Settings: Sendable {
  /// Settings
    public static let title = SwiftUINavigationStrings.tr("Localizable", "settings.title")

    public enum Appearance: Sendable {
    /// Auto
      public static let auto = SwiftUINavigationStrings.tr("Localizable", "settings.appearance.auto")
      /// Dark
      public static let dark = SwiftUINavigationStrings.tr("Localizable", "settings.appearance.dark")
      /// Light
      public static let light = SwiftUINavigationStrings.tr("Localizable", "settings.appearance.light")
      /// Color Mode
      public static let mode = SwiftUINavigationStrings.tr("Localizable", "settings.appearance.mode")
      /// Appearance
      public static let title = SwiftUINavigationStrings.tr("Localizable", "settings.appearance.title")
    }

    public enum Language: Sendable {
    /// Select Language
      public static let select = SwiftUINavigationStrings.tr("Localizable", "settings.language.select")
      /// Language
      public static let title = SwiftUINavigationStrings.tr("Localizable", "settings.language.title")
    }
  }

  public enum Tab: Sendable {
  /// Dashboard
    public static let dashboard = SwiftUINavigationStrings.tr("Localizable", "tab.dashboard")
    /// Settings
    public static let settings = SwiftUINavigationStrings.tr("Localizable", "tab.settings")
  }
}
// swiftlint:enable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:enable nesting type_body_length type_name

// MARK: - Implementation Details

extension SwiftUINavigationStrings {
  private static func tr(_ table: String, _ key: String, _ args: CVarArg...) -> String {
    let format = Bundle.module.localizedString(forKey: key, value: nil, table: table)
    return String(format: format, locale: Locale.current, arguments: args)
  }
}

// swiftlint:disable convenience_type
// swiftformat:enable all
// swiftlint:enable all
