import SwiftUI

struct DashboardView: View {
    @StateObject private var viewModel = DashboardViewModel()
    @ObservedObject private var localizationManager = LocalizationManager.shared
    
    var body: some View {
        NavigationStack {
            List(viewModel.flows) { flow in
                FlowButton(flow: flow) {
                    viewModel.startFlow(flow.flowType)
                }
            }
            .navigationTitle(NSLocalizedString("dashboard.title", bundle: localizationManager.bundle, comment: ""))
            .fullScreenCover(item: $viewModel.activeFlow) { flowType in
                flowView(for: flowType)
            }
        }
    }
    
    @ViewBuilder
    private func flowView(for flowType: FlowType) -> some View {
        switch flowType {
        case .onboarding:
            OnboardingFlowView {
                viewModel.endFlow()
            }
        case .purchase:
            PurchaseFlowView {
                viewModel.endFlow()
            }
        }
    }
}

// MARK: - Flow Type Extension for Identifiable

extension FlowType: Identifiable {
    var id: Self { self }
}

// MARK: - Flow Button Component

struct FlowButton: View {
    let flow: FlowItem
    let action: () -> Void
    
    @ObservedObject private var localizationManager = LocalizationManager.shared
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Image(systemName: flow.iconName)
                    .font(.title2)
                    .foregroundStyle(.yellow)
                    .frame(width: 44, height: 44)
                    .background(Color.accentColor.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(NSLocalizedString(flow.titleKey, bundle: localizationManager.bundle, comment: ""))
                        .font(.headline)
                        .foregroundStyle(.primary)
                    
                    Text(NSLocalizedString(flow.descriptionKey, bundle: localizationManager.bundle, comment: ""))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(.vertical, 8)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    DashboardView()
}
