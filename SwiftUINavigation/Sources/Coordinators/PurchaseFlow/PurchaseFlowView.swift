import SwiftUI

// MARK: - Purchase Flow View

struct PurchaseFlowView: View {
    @StateObject private var coordinator: PurchaseCoordinator
    
    init(onComplete: @escaping () -> Void) {
        _coordinator = StateObject(wrappedValue: PurchaseCoordinator(onComplete: onComplete))
    }
    
    var body: some View {
        FlowContainer(
            coordinator: coordinator,
            initialContent: {
                ProductSelectionView(coordinator: coordinator)
            },
            stepContent: { step in
                switch step {
                case .cart:
                    CartView(coordinator: coordinator)
                case .checkout:
                    CheckoutView(coordinator: coordinator)
                }
            }
        )
    }
}

// MARK: - Product Selection View

private struct ProductSelectionView: View {
    @ObservedObject var coordinator: PurchaseCoordinator
    @ObservedObject private var localizationManager = LocalizationManager.shared
    
    var body: some View {
        VStack(spacing: 24) {
            Text(NSLocalizedString("purchase.product.subtitle", bundle: localizationManager.bundle, comment: ""))
                .font(.title3)
                .foregroundStyle(.secondary)
                .padding(.top)
            
            ForEach(coordinator.products) { product in
                ProductCard(product: product) {
                    coordinator.selectProduct(product)
                }
            }
            
            Spacer()
        }
        .padding()
        .navigationTitle(NSLocalizedString("purchase.product.title", bundle: localizationManager.bundle, comment: ""))
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button(NSLocalizedString("common.cancel", bundle: localizationManager.bundle, comment: "")) {
                    coordinator.complete()
                }
            }
        }
    }
}

// MARK: - Product Card

private struct ProductCard: View {
    let product: Product
    let action: () -> Void
    
    @ObservedObject private var localizationManager = LocalizationManager.shared
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Image(systemName: product.iconName)
                    .font(.title)
                    .foregroundStyle(.white)
                    .frame(width: 50, height: 50)
                    .background(Color.accentColor.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(product.name)
                        .font(.headline)
                        .foregroundStyle(.primary)
                    
                    Text(String(format: "$%.2f", product.price))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
                
                Text(NSLocalizedString("purchase.product.select", bundle: localizationManager.bundle, comment: ""))
                    .font(.subheadline.bold())
                    .foregroundStyle(.blue)
            }
            .padding()
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Cart View

private struct CartView: View {
    @ObservedObject var coordinator: PurchaseCoordinator
    @ObservedObject private var localizationManager = LocalizationManager.shared
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            if let product = coordinator.selectedProduct {
                VStack(spacing: 16) {
                    Image(systemName: product.iconName)
                        .font(.system(size: 60))
                        .foregroundStyle(.primary)
                    
                    VStack(spacing: 8) {
                        Text(NSLocalizedString("purchase.cart.item", bundle: localizationManager.bundle, comment: ""))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        
                        Text(product.name)
                            .font(.title2.bold())
                        
                        Text(String(format: "$%.2f", product.price))
                            .font(.title3)
                            .foregroundStyle(.green)
                    }
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            
            Spacer()
            
            Button(action: {
                coordinator.navigate(to: .checkout)
            }) {
                Text(NSLocalizedString("purchase.cart.checkout", bundle: localizationManager.bundle, comment: ""))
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
        .navigationTitle(NSLocalizedString("purchase.cart.title", bundle: localizationManager.bundle, comment: ""))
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

// MARK: - Checkout View

private struct CheckoutView: View {
    @ObservedObject var coordinator: PurchaseCoordinator
    @ObservedObject private var localizationManager = LocalizationManager.shared
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            if coordinator.purchaseComplete {
                // Success state
                VStack(spacing: 16) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 80))
                        .foregroundStyle(.green)
                    
                    Text(NSLocalizedString("purchase.checkout.success", bundle: localizationManager.bundle, comment: ""))
                        .font(.title2.bold())
                }
            } else {
                // Checkout state
                VStack(spacing: 16) {
                    Image(systemName: "creditcard.fill")
                        .font(.system(size: 60))
                        .foregroundStyle(.yellow )
                    
                    Text(NSLocalizedString("purchase.checkout.subtitle", bundle: localizationManager.bundle, comment: ""))
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }
            }
            
            Spacer()
            
            if !coordinator.purchaseComplete {
                Button(action: {
                    coordinator.completePurchase()
                }) {
                    Text(NSLocalizedString("purchase.checkout.complete", bundle: localizationManager.bundle, comment: ""))
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding(.horizontal)
            }
        }
        .padding()
        .navigationTitle(NSLocalizedString("purchase.checkout.title", bundle: localizationManager.bundle, comment: ""))
        .navigationBarBackButtonHidden(true)
        .toolbar {
            if !coordinator.purchaseComplete {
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
}

#Preview {
    PurchaseFlowView(onComplete: {})
}
