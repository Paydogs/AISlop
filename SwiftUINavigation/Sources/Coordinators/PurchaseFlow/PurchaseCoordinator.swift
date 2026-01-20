import SwiftUI

// MARK: - Purchase Steps

enum PurchaseStep: String, Hashable, CaseIterable {
    case cart
    case checkout
}

// MARK: - Product Model

struct Product: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let price: Double
    let iconName: String
}

// MARK: - Purchase Coordinator

@MainActor
final class PurchaseCoordinator: BaseCoordinator<PurchaseStep> {
    @Published var products: [Product] = [
        Product(name: "Basic Plan", price: 9.99, iconName: "star"),
        Product(name: "Pro Plan", price: 19.99, iconName: "star.fill"),
        Product(name: "Enterprise", price: 49.99, iconName: "building.2")
    ]
    
    @Published var selectedProduct: Product?
    @Published var purchaseComplete: Bool = false
    
    func selectProduct(_ product: Product) {
        selectedProduct = product
        navigate(to: .cart)
    }
    
    func proceedToCheckout() {
        navigate(to: .checkout)
    }
    
    func completePurchase() {
        purchaseComplete = true
        // After a delay, complete the flow
        Task {
            try? await Task.sleep(nanoseconds: 1_500_000_000)
            complete()
        }
    }
}
