import SwiftUI

// MARK: - Flow Definition

struct FlowItem: Identifiable {
    let id = UUID()
    let titleKey: String
    let descriptionKey: String
    let iconName: String
    let flowType: FlowType
}

enum FlowType: Hashable {
    case onboarding
    case purchase
}

// MARK: - Dashboard View Model

@MainActor
final class DashboardViewModel: ObservableObject {
    @Published var flows: [FlowItem] = [
        FlowItem(
            titleKey: "dashboard.flow.onboarding",
            descriptionKey: "dashboard.flow.onboarding.description",
            iconName: "person.crop.circle.badge.checkmark",
            flowType: .onboarding
        ),
        FlowItem(
            titleKey: "dashboard.flow.purchase",
            descriptionKey: "dashboard.flow.purchase.description",
            iconName: "cart.fill",
            flowType: .purchase
        )
    ]
    
    @Published var activeFlow: FlowType?
    
    func startFlow(_ type: FlowType) {
        activeFlow = type
    }
    
    func endFlow() {
        activeFlow = nil
    }
}
