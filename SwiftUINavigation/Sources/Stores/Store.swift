import Foundation
import Combine

// MARK: - Store Protocol

/// A Flux-style store that manages state and handles actions
@MainActor
public protocol Store: ObservableObject {
    associatedtype State
    associatedtype Action
    
    /// The current state of the store
    var state: State { get }
    
    /// Dispatch an action to modify the state
    func dispatch(_ action: Action) async
}

// MARK: - Middleware

/// Middleware that can intercept actions before they reach the reducer
@MainActor
public protocol Middleware {
    associatedtype Action
    associatedtype State
    
    func process(action: Action, state: State) async -> Action?
}

// MARK: - Base Store Implementation

/// A concrete base store implementation using async/await
@MainActor
public class BaseStore<State, Action>: ObservableObject {
    @Published public private(set) var state: State
    
    private let reducer: (State, Action) -> State
    private var middlewares: [(Action, State) async -> Action?] = []
    
    public init(initialState: State, reducer: @escaping (State, Action) -> State) {
        self.state = initialState
        self.reducer = reducer
    }
    
    /// Add middleware to intercept actions
    public func addMiddleware(_ middleware: @escaping (Action, State) async -> Action?) {
        middlewares.append(middleware)
    }
    
    /// Dispatch an action through middlewares and reducer
    public func dispatch(_ action: Action) async {
        var currentAction: Action? = action
        
        // Process through all middlewares
        for middleware in middlewares {
            guard let act = currentAction else { return }
            currentAction = await middleware(act, state)
        }
        
        // Apply reducer if action wasn't cancelled by middleware
        if let finalAction = currentAction {
            state = reducer(state, finalAction)
        }
    }
    
    /// Dispatch an action synchronously (for use in non-async contexts)
    public func dispatchSync(_ action: Action) {
        Task { @MainActor in
            await dispatch(action)
        }
    }
}
