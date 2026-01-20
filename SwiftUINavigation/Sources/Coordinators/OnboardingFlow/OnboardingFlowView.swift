import SwiftUI

// MARK: - Onboarding Flow View

struct OnboardingFlowView: View {
    @StateObject private var coordinator: OnboardingCoordinator
    
    init(onComplete: @escaping () -> Void) {
        _coordinator = StateObject(wrappedValue: OnboardingCoordinator(onComplete: onComplete))
    }
    
    var body: some View {
        FlowContainer(
            coordinator: coordinator,
            initialContent: {
                WelcomeStepView(coordinator: coordinator)
            },
            stepContent: { step in
                switch step {
                case .profile:
                    ProfileStepView(coordinator: coordinator)
                case .preferences:
                    PreferencesStepView(coordinator: coordinator)
                case .complete:
                    CompleteStepView(coordinator: coordinator)
                }
            }
        )
    }
}

// MARK: - Welcome Step

private struct WelcomeStepView: View {
    @ObservedObject var coordinator: OnboardingCoordinator
    @ObservedObject private var localizationManager = LocalizationManager.shared
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            Image(systemName: "hand.wave.fill")
                .font(.system(size: 80))
                .foregroundStyle(.blue)
            
            VStack(spacing: 12) {
                Text(NSLocalizedString("onboarding.welcome.title", bundle: localizationManager.bundle, comment: ""))
                    .font(.largeTitle.bold())
                
                Text(NSLocalizedString("onboarding.welcome.subtitle", bundle: localizationManager.bundle, comment: ""))
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            Button(action: {
                coordinator.navigate(to: .profile)
            }) {
                Text(NSLocalizedString("onboarding.welcome.continue", bundle: localizationManager.bundle, comment: ""))
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.accentColor)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .padding(.horizontal)
        }
        .padding()
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button(NSLocalizedString("common.cancel", bundle: localizationManager.bundle, comment: "")) {
                    coordinator.complete()
                }
            }
        }
    }
}

// MARK: - Profile Step

private struct ProfileStepView: View {
    @ObservedObject var coordinator: OnboardingCoordinator
    @ObservedObject private var localizationManager = LocalizationManager.shared
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            Image(systemName: "person.circle.fill")
                .font(.system(size: 80))
                .foregroundStyle(.gray)
            
            VStack(spacing: 12) {
                Text(NSLocalizedString("onboarding.profile.title", bundle: localizationManager.bundle, comment: ""))
                    .font(.largeTitle.bold())
                
                Text(NSLocalizedString("onboarding.profile.subtitle", bundle: localizationManager.bundle, comment: ""))
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }
            
            TextField(
                NSLocalizedString("onboarding.profile.name", bundle: localizationManager.bundle, comment: ""),
                text: $coordinator.userName
            )
            .textFieldStyle(.roundedBorder)
            .padding(.horizontal)
            
            Spacer()
            
            Button(action: {
                coordinator.navigate(to: .preferences)
            }) {
                Text(NSLocalizedString("onboarding.profile.continue", bundle: localizationManager.bundle, comment: ""))
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.accentColor)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .padding(.horizontal)
        }
        .padding()
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: { coordinator.goBack() }) {
                    HStack {
                        Image(systemName: "chevron.left")
                        Text(NSLocalizedString("common.back", bundle: localizationManager.bundle, comment: ""))
                    }
                }
            }
        }
    }
}

// MARK: - Preferences Step

private struct PreferencesStepView: View {
    @ObservedObject var coordinator: OnboardingCoordinator
    @ObservedObject private var localizationManager = LocalizationManager.shared
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            Image(systemName: "slider.horizontal.3")
                .font(.system(size: 80))
                .foregroundStyle(.brown)
            
            VStack(spacing: 12) {
                Text(NSLocalizedString("onboarding.preferences.title", bundle: localizationManager.bundle, comment: ""))
                    .font(.largeTitle.bold())
                
                Text(NSLocalizedString("onboarding.preferences.subtitle", bundle: localizationManager.bundle, comment: ""))
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }
            
            Toggle(
                NSLocalizedString("onboarding.preferences.notifications", bundle: localizationManager.bundle, comment: ""),
                isOn: $coordinator.notificationsEnabled
            )
            .padding(.horizontal)
            
            Spacer()
            
            Button(action: {
                coordinator.navigate(to: .complete)
            }) {
                Text(NSLocalizedString("onboarding.preferences.continue", bundle: localizationManager.bundle, comment: ""))
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.accentColor)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .padding(.horizontal)
        }
        .padding()
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: { coordinator.goBack() }) {
                    HStack {
                        Image(systemName: "chevron.left")
                        Text(NSLocalizedString("common.back", bundle: localizationManager.bundle, comment: ""))
                    }
                }
            }
        }
    }
}

// MARK: - Complete Step

private struct CompleteStepView: View {
    @ObservedObject var coordinator: OnboardingCoordinator
    @ObservedObject private var localizationManager = LocalizationManager.shared
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 80))
                .foregroundStyle(.green)
            
            VStack(spacing: 12) {
                Text(NSLocalizedString("onboarding.complete.title", bundle: localizationManager.bundle, comment: ""))
                    .font(.largeTitle.bold())
                
                Text(NSLocalizedString("onboarding.complete.subtitle", bundle: localizationManager.bundle, comment: ""))
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            Button(action: {
                coordinator.complete()
            }) {
                Text(NSLocalizedString("onboarding.complete.finish", bundle: localizationManager.bundle, comment: ""))
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.accentColor)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .padding(.horizontal)
        }
        .padding()
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    OnboardingFlowView(onComplete: {})
}
