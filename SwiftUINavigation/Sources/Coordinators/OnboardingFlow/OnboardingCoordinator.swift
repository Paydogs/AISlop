import SwiftUI

// MARK: - Onboarding Steps

enum OnboardingStep: String, Hashable, CaseIterable {
    case profile
    case preferences
    case complete
}

// MARK: - Onboarding Coordinator

@MainActor
final class OnboardingCoordinator: BaseCoordinator<OnboardingStep> {
    @Published var userName: String = ""
    @Published var notificationsEnabled: Bool = true
    
    func startFlow() {
        // Start at welcome (root), navigate to profile on continue
        navigate(to: .profile)
    }
    
    func goToPreferences() {
        navigate(to: .preferences)
    }
    
    func goToComplete() {
        navigate(to: .complete)
    }
}
