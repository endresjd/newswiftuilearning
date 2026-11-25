//
//  ComplexObject.swift
//  CombineTestingsTests
//
//  Created by John Endres on 10/24/25.
//

import Combine
import Foundation

/// An observable object that demonstrates Combine publishers alongside async/await work.
///
/// The object exposes a publisher that emits integers one at a time, a consumer that
/// subscribes to it, and an async function that toggles ``isLoading`` while it runs.
class ComplexObject: ObservableObject {
    /// Whether work is currently in progress.
    ///
    /// Set to `true` while ``executeFunction(delay:)`` is running or while
    /// ``consumeElements()`` is receiving elements other than the last one.
    @Published var isLoading = false

    /// The set of subscriptions kept alive for the lifetime of the object.
    var cancellable: Set<AnyCancellable> = []

    /// Integer publisher.
    ///
    /// Publishes each element of the array individually (Int) rather than the whole array.
    /// Elements are delayed by 1 second from their original emission.
    let elementPublisher1 = Just([1, 2, 3, 4, 5])
        .flatMap { array in
            array.publisher
        }
        .delay(for: .seconds(1), scheduler: DispatchQueue.main)

    /// Example consumer showing how to subscribe to the elementPublisher.
    func consumeElements() {
        elementPublisher1
            .sink { [weak self] value in
                // handle each element: 1, 2, 3, 4, 5 (each delayed by 1 second)
                print("element: \(value)")
                self?.isLoading = (value != 5)
            }
            .store(in: &cancellable)
    }

    /// Simulates asynchronous work by sleeping for the given duration.
    ///
    /// ``isLoading`` is set to `true` for the duration of the call and reset to `false`
    /// when the function exits, whether it completes normally or throws. The function
    /// runs on the caller's actor (`nonisolated(nonsending)`).
    ///
    /// ```swift
    /// let object = ComplexObject()
    ///
    /// try await object.executeFunction(delay: 0.5)
    /// ```
    ///
    /// - Parameter delay: The number of seconds to sleep. The default is 1 second.
    /// - Throws: `CancellationError` if the surrounding task is cancelled while sleeping.
    nonisolated(nonsending) func executeFunction(delay: Double = 1.0) async throws {
        // nonisolated: the function is not bound to any specific actor's isolation.
        // nonsending: the function does not send execution away from the caller's actor.
        // nonisolated(nonsending) keeps this async function on the caller's actor instead of
        // hopping to the global executor, so isLoading can be mutated without Sendable checks.
        defer {
            isLoading = false
        }

        isLoading = true

        try await Task.sleep(for: .seconds(delay))
    }

    /// Creates a new instance with ``isLoading`` set to `false` and no subscriptions.
    init() {
    }
}
