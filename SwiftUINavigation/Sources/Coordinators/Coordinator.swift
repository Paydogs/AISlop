import SwiftUI

// MARK: - Coordinator Protocol

/// Base protocol for flow coordinators
@MainActor
public protocol Coordinator: ObservableObject {
    associatedtype Step: Hashable
    
    /// Current navigation path
    var path: NavigationPath { get set }
    
    /// Navigate to a specific step
    func navigate(to step: Step)
    
    /// Go back one step
    func goBack()
    
    /// Complete the flow
    func complete()
}

// MARK: - Base Coordinator Implementation

/// A reusable base coordinator that manages navigation state
@MainActor
public class BaseCoordinator<Step: Hashable>: ObservableObject, Coordinator {
    @Published public var path = NavigationPath()
    
    private let onComplete: () -> Void
    
    public init(onComplete: @escaping () -> Void) {
        self.onComplete = onComplete
    }
    
    public func navigate(to step: Step) {
        path.append(step)
    }
    
    public func goBack() {
        if !path.isEmpty {
            path.removeLast()
        }
    }
    
    public func complete() {
        onComplete()
    }
}

// MARK: - Flow Container View

/// A reusable container for flow-based navigation
public struct FlowContainer<Step: Hashable, Content: View, StepContent: View>: View {
    @ObservedObject var coordinator: BaseCoordinator<Step>
    let initialContent: () -> Content
    let stepContent: (Step) -> StepContent
    
    public init(
        coordinator: BaseCoordinator<Step>,
        @ViewBuilder initialContent: @escaping () -> Content,
        @ViewBuilder stepContent: @escaping (Step) -> StepContent
    ) {
        self.coordinator = coordinator
        self.initialContent = initialContent
        self.stepContent = stepContent
    }
    
    public var body: some View {
        NavigationStack(path: $coordinator.path) {
            initialContent()
                .navigationDestination(for: Step.self) { step in
                    stepContent(step)
                }
        }
    }
}
