//
//  OwnershipDemo.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 11/25/26.
//

import Foundation

/// Runs small experiments with `UniqueBox`, `Ref`, and `MutableRef` and reports what happened.
///
/// All three types come from the Swift standard library and are about *ownership*, meaning who is
/// responsible for a value and who is allowed to read or change it:
///
/// - `UniqueBox<Value>` owns a value on the heap. There is exactly one owner, so the box cannot be
///   copied. Handing it to someone else moves it, and the previous owner can no longer use it.
/// - `Ref<Value>` is a safe, read-only reference to a value that someone else owns. Many `Ref`s to the
///   same value can exist at once because nobody can change the value while they do.
/// - `MutableRef<Value>` is a safe reference that can read and write the value in place. Only one can
///   exist at a time, and the original value cannot be touched while it is alive.
///
/// `Ref` and `MutableRef` cannot outlive the value they refer to. The compiler enforces that, so
/// unlike an unsafe pointer there is no way to end up with a dangling reference.
///
/// - SeeAlso: [UniqueBox](https://developer.apple.com/documentation/swift/uniquebox)
/// - SeeAlso: [Ref](https://developer.apple.com/documentation/swift/ref)
/// - SeeAlso: [MutableRef](https://developer.apple.com/documentation/swift/mutableref)
@available(iOS 27, *)
enum OwnershipDemo {
    /// Demonstrates a `UniqueBox` owning a value on the heap and moving that ownership.
    ///
    /// - Returns: A description of each step.
    static func uniqueBoxLines() -> [String] {
        var lines: [String] = []

        // The score now lives on the heap and the box is its only owner.
        // `UniqueBox` is like a class instance with exactly one reference, and it is
        // cheap to move around because only the box itself moves, not the score.
        var box = UniqueBox(PlayerScore(name: "Ada", points: 10))

        lines.append("Created box with \(box.value.points) points")

        // `value` reads and writes the stored score in place, with no copy.
        box.value.points += 5

        lines.append("Changed in place to \(box.value.points) points")

        // Assigning a box to another name moves it. A `UniqueBox` cannot be copied,
        // so `box` is no longer usable after this line and the compiler rejects any use of it.
        let movedBox = box

        lines.append("Moved the box to a new owner")

        // `consume` hands the box to a function that takes it with `consuming`.
        // The function becomes the owner and the box is freed when it returns.
        let remainingPoints = finalPoints(of: consume movedBox)

        lines.append("The new owner read \(remainingPoints) points and released the box")

        return lines
    }

    /// Demonstrates `Ref` giving read-only access to a value that is owned elsewhere.
    ///
    /// - Returns: A description of each step.
    static func refLines() -> [String] {
        var lines: [String] = []

        // `score` is an ordinary local that owns its value.
        let score = PlayerScore(name: "Grace", points: 20)

        // A `Ref` borrows `score` for reading. It does not copy it, and it cannot change it.
        // While the `Ref` is alive nothing can write to `score`, which keeps the reads consistent.
        let firstRef = Ref(score)
        let secondRef = Ref(score)

        lines.append("Two Refs at the same time are fine because both only read")
        lines.append(describe(firstRef))
        lines.append(describe(secondRef))

        return lines
    }

    /// Demonstrates `MutableRef` changing a value that is owned elsewhere.
    ///
    /// - Returns: A description of each step.
    static func mutableRefLines() -> [String] {
        var lines: [String] = []

        // `score` is an ordinary local that owns its value.
        var score = PlayerScore(name: "Katherine", points: 30)

        // A `MutableRef` borrows `score` for reading and writing. It is created with `&`, just like
        // passing an `inout` argument, and it gives exclusive access for as long as it is alive.
        // Reading or writing `score` directly while the `MutableRef` is still in use is a compile error.
        var ref = MutableRef(&score)

        addBonus(to: &ref, points: 7)

        lines.append("Changed through the MutableRef to \(ref.value.points) points")

        // The last use of `ref` was above, so the exclusive access has ended
        // and `score` can be used directly again. It holds the change made through the reference.
        lines.append("The original now has \(score.points) points")

        return lines
    }

    /// Takes ownership of a box and reads its value.
    ///
    /// - Parameter box: The box to consume. The caller can no longer use it.
    /// - Returns: The points stored in the box.
    static func finalPoints(of box: consuming UniqueBox<PlayerScore>) -> Int {
        box.value.points
    }

    /// Describes a score through a read-only reference.
    ///
    /// - Parameter score: A reference to the score to describe.
    /// - Returns: A sentence describing the score.
    static func describe(_ score: Ref<PlayerScore>) -> String {
        "\(score.value.name) has \(score.value.points) points"
    }

    /// Adds points to a score through a mutable reference.
    ///
    /// - Parameters:
    ///   - score: A reference to the score to change.
    ///   - points: The number of points to add.
    static func addBonus(to score: inout MutableRef<PlayerScore>, points: Int) {
        score.value.points += points
    }
}
