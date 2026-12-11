//
//  AlgorithmsDemo.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import Algorithms
import Foundation

/// Pure functions that wrap the algorithms from the Swift Algorithms package.
///
/// Each function exposes one algorithm so that the views stay simple and the results can be unit tested.
/// The functions guard against arguments that the package would treat as a programmer error, such as a
/// chunk size of zero, and return an empty result instead.
enum AlgorithmsDemo {
    // MARK: - Combinatorics

    /// Returns every way to choose letters from a string where the order does not matter.
    ///
    /// Uses `combinations(ofCount:)`.
    ///
    /// - Parameters:
    ///   - letters: The letters to choose from.
    ///   - count: The number of letters in each combination.
    /// - Returns: Each combination as a string, in lexicographic order of position.
    static func combinations(of letters: String, count: Int) -> [String] {
        guard count >= 0 else {
            return []
        }

        let sequence = letters.combinations(ofCount: count)

        return sequence.map { combination in
            String(combination)
        }
    }

    /// Returns every way to arrange letters from a string where the order matters.
    ///
    /// Uses `permutations(ofCount:)`.
    ///
    /// - Parameters:
    ///   - letters: The letters to arrange.
    ///   - count: The number of letters in each arrangement.
    /// - Returns: Each permutation as a string.
    static func permutations(of letters: String, count: Int) -> [String] {
        guard count >= 0 else {
            return []
        }

        let sequence = letters.permutations(ofCount: count)

        return sequence.map { permutation in
            String(permutation)
        }
    }

    // MARK: - Chunking and windows

    /// Splits values into consecutive chunks of a fixed size, where the last chunk may be shorter.
    ///
    /// Uses `chunks(ofCount:)`.
    ///
    /// - Parameters:
    ///   - values: The values to split.
    ///   - size: The maximum number of values in each chunk.
    /// - Returns: The chunks, or an empty array when `size` is not positive.
    static func chunks(of values: [Int], size: Int) -> [[Int]] {
        guard size > 0 else {
            return []
        }

        let sequence = values.chunks(ofCount: size)

        return sequence.map { chunk in
            Array(chunk)
        }
    }

    /// Splits values into a number of chunks whose sizes differ by at most one.
    ///
    /// Uses `evenlyChunked(in:)`.
    ///
    /// - Parameters:
    ///   - values: The values to split.
    ///   - count: The number of chunks to create.
    /// - Returns: The chunks, or an empty array when `count` is not positive.
    static func evenlyChunked(_ values: [Int], in count: Int) -> [[Int]] {
        guard count > 0 else {
            return []
        }

        let sequence = values.evenlyChunked(in: count)

        return sequence.map { chunk in
            Array(chunk)
        }
    }

    /// Returns every overlapping run of consecutive values of a fixed size.
    ///
    /// Uses `windows(ofCount:)`.
    ///
    /// - Parameters:
    ///   - values: The values to slide the window over.
    ///   - size: The number of values in each window.
    /// - Returns: The windows, or an empty array when `size` is not positive.
    static func windows(of values: [Int], size: Int) -> [[Int]] {
        guard size > 0 else {
            return []
        }

        let sequence = values.windows(ofCount: size)

        return sequence.map { window in
            Array(window)
        }
    }

    /// Splits values into runs where each value is at least as large as the one before it.
    ///
    /// Uses `chunked(by:)`.
    ///
    /// - Parameter values: The values to split.
    /// - Returns: The ascending runs in their original order.
    static func ascendingRuns(in values: [Int]) -> [[Int]] {
        let runs = values.chunked { previous, next in
            previous <= next
        }

        return runs.map { run in
            Array(run)
        }
    }

    /// Groups adjacent words that share the same length.
    ///
    /// Uses `chunked(on:)`. Only adjacent elements are grouped, so sort first to gather all of a length.
    ///
    /// - Parameter words: The words to group.
    /// - Returns: One description per group, such as `3: cat, dog`.
    static func groupedByLength(_ words: [String]) -> [String] {
        let groups = words.chunked { word in
            word.count
        }

        return groups.map { length, group in
            "\(length): \(group.joined(separator: ", "))"
        }
    }

    // MARK: - Uniqueness

    /// Removes duplicate values while keeping the first occurrence of each.
    ///
    /// Uses `uniqued()`.
    ///
    /// - Parameter values: The values that may contain duplicates.
    /// - Returns: The values without duplicates, in their original order.
    static func uniqued(_ values: [Int]) -> [Int] {
        Array(values.uniqued())
    }

    /// Removes words that match an earlier word when the case is ignored.
    ///
    /// Uses `uniqued(on:)`.
    ///
    /// - Parameter words: The words that may contain case-insensitive duplicates.
    /// - Returns: The first spelling of each word, in their original order.
    static func uniquedIgnoringCase(_ words: [String]) -> [String] {
        let unique = words.uniqued { word in
            word.lowercased()
        }

        return Array(unique)
    }

    /// Removes every `nil` from a sequence of optional values.
    ///
    /// Uses `compacted()`.
    ///
    /// - Parameter values: The optional values.
    /// - Returns: The unwrapped non-`nil` values.
    static func compacted(_ values: [Int?]) -> [Int] {
        Array(values.compacted())
    }

    // MARK: - Shaping sequences

    /// Returns every n-th value, starting with the first.
    ///
    /// Uses `striding(by:)`.
    ///
    /// - Parameters:
    ///   - values: The values to stride through.
    ///   - step: The distance between the values that are kept.
    /// - Returns: The selected values, or an empty array when `step` is not positive.
    static func striding(_ values: [Int], by step: Int) -> [Int] {
        guard step > 0 else {
            return []
        }

        return Array(values.striding(by: step))
    }

    /// Returns the difference between each value and the one that follows it.
    ///
    /// Uses `adjacentPairs()`.
    ///
    /// - Parameter values: The values to compare.
    /// - Returns: One difference for each neighboring pair.
    static func adjacentDifferences(_ values: [Int]) -> [Int] {
        let pairs = values.adjacentPairs()

        return pairs.map { first, second in
            second - first
        }
    }

    /// Repeats a sequence a fixed number of times.
    ///
    /// Uses `cycled(times:)`.
    ///
    /// - Parameters:
    ///   - values: The values to repeat.
    ///   - times: The number of repetitions.
    /// - Returns: The repeated values, or an empty array when `times` is negative.
    static func cycled(_ values: [Int], times: Int) -> [Int] {
        guard times >= 0 else {
            return []
        }

        return Array(values.cycled(times: times))
    }

    /// Takes a fixed number of values from a sequence that repeats forever.
    ///
    /// Uses `cycled()`, which never ends, so the result is limited with `prefix(_:)`.
    ///
    /// - Parameters:
    ///   - values: The values to repeat.
    ///   - length: The number of values to take.
    /// - Returns: The first `length` values of the endless sequence, or an empty array when `values` is empty.
    static func cycledPrefix(_ values: [Int], length: Int) -> [Int] {
        guard !values.isEmpty, length >= 0 else {
            return []
        }

        return Array(values.cycled().prefix(length))
    }

    /// Places a separator between every pair of neighboring elements.
    ///
    /// Uses `interspersed(with:)`.
    ///
    /// - Parameters:
    ///   - words: The elements to separate.
    ///   - separator: The value to insert between elements.
    /// - Returns: The elements with the separator between each pair.
    static func interspersed(_ words: [String], with separator: String) -> [String] {
        Array(words.interspersed(with: separator))
    }

    /// Pairs every element with its index, which is useful with `ForEach` and `enumerated()` alternatives.
    ///
    /// Uses `indexed()`.
    ///
    /// - Parameter words: The elements to index.
    /// - Returns: One description per element, such as `0: apple`.
    static func indexed(_ words: [String]) -> [String] {
        let indexedWords = words.indexed()

        return indexedWords.map { index, word in
            "\(index): \(word)"
        }
    }

    // MARK: - Selecting

    /// Returns the smallest values in ascending order without sorting everything.
    ///
    /// Uses `min(count:)`.
    ///
    /// - Parameters:
    ///   - values: The values to search.
    ///   - count: The number of values to return.
    /// - Returns: The smallest values, or an empty array when `count` is negative.
    static func smallest(_ values: [Int], count: Int) -> [Int] {
        guard count >= 0 else {
            return []
        }

        return values.min(count: count)
    }

    /// Returns the largest values in ascending order without sorting everything.
    ///
    /// Uses `max(count:)`.
    ///
    /// - Parameters:
    ///   - values: The values to search.
    ///   - count: The number of values to return.
    /// - Returns: The largest values, or an empty array when `count` is negative.
    static func largest(_ values: [Int], count: Int) -> [Int] {
        guard count >= 0 else {
            return []
        }

        return values.max(count: count)
    }

    /// Finds the smallest and largest values in a single pass.
    ///
    /// Uses `minAndMax()`.
    ///
    /// - Parameter values: The values to search.
    /// - Returns: The smallest and largest values, or `nil` when `values` is empty.
    static func minAndMax(_ values: [Int]) -> (min: Int, max: Int)? {
        values.minAndMax()
    }

    /// Picks random values with no repeats and in no particular order.
    ///
    /// Uses `randomSample(count:)`.
    ///
    /// - Parameters:
    ///   - values: The values to sample from.
    ///   - count: The number of values to pick.
    /// - Returns: The sampled values, or an empty array when `count` is negative.
    static func randomSample(_ values: [Int], count: Int) -> [Int] {
        guard count >= 0 else {
            return []
        }

        return values.randomSample(count: count)
    }

    /// Picks random values with no repeats while keeping their original relative order.
    ///
    /// Uses `randomStableSample(count:)`.
    ///
    /// - Parameters:
    ///   - values: The values to sample from.
    ///   - count: The number of values to pick.
    /// - Returns: The sampled values in their original order, or an empty array when `count` is negative.
    static func randomStableSample(_ values: [Int], count: Int) -> [Int] {
        guard count >= 0 else {
            return []
        }

        return values.randomStableSample(count: count)
    }

    // MARK: - Partitioning and reductions

    /// Moves odd values after the even values while keeping the relative order inside each group.
    ///
    /// Uses `stablePartition(by:)`.
    ///
    /// - Parameter values: The values to partition.
    /// - Returns: The even values followed by the odd values.
    static func evensThenOdds(_ values: [Int]) -> [Int] {
        var partitioned = values

        _ = partitioned.stablePartition { value in
            !value.isMultiple(of: 2)
        }

        return partitioned
    }

    /// Finds the position where a sorted collection first satisfies a condition.
    ///
    /// Uses `partitioningIndex(where:)`, which uses a binary search.
    ///
    /// - Parameters:
    ///   - sortedValues: The values in ascending order.
    ///   - threshold: The smallest value that should be at or after the returned index.
    /// - Returns: The index of the first value that is at least `threshold`, or the end index when none is.
    static func firstIndex(in sortedValues: [Int], atLeast threshold: Int) -> Int {
        sortedValues.partitioningIndex { value in
            value >= threshold
        }
    }

    /// Returns the running total after each value.
    ///
    /// Uses `reductions(_:)`.
    ///
    /// - Parameter values: The values to add up.
    /// - Returns: The sum of the values up to and including each position.
    static func runningTotals(_ values: [Int]) -> [Int] {
        values.reductions { total, value in
            total + value
        }
    }

    // MARK: - Combining sequences

    /// Returns every pairing of an element from one sequence with an element from another.
    ///
    /// Uses `product(_:_:)`.
    ///
    /// - Parameters:
    ///   - sizes: The first sequence.
    ///   - colors: The second sequence.
    /// - Returns: One description per pairing, such as `S Red`.
    static func product(_ sizes: [String], _ colors: [String]) -> [String] {
        let pairs = Algorithms.product(sizes, colors)

        return pairs.map { size, color in
            "\(size) \(color)"
        }
    }

    /// Joins two sequences into one without copying either of them.
    ///
    /// Uses `chain(_:_:)`.
    ///
    /// - Parameters:
    ///   - first: The values that come first.
    ///   - second: The values that come after the first.
    /// - Returns: The values of `first` followed by the values of `second`.
    static func chained(_ first: [Int], _ second: [Int]) -> [Int] {
        Array(chain(first, second))
    }

    // MARK: - Trimming and rotating

    /// Removes whitespace from both ends of a string.
    ///
    /// Uses `trimming(while:)`.
    ///
    /// - Parameter text: The text to trim.
    /// - Returns: The text without leading and trailing whitespace.
    static func trimmed(_ text: String) -> String {
        let trimmedText = text.trimming { character in
            character.isWhitespace
        }

        return String(trimmedText)
    }

    /// Moves values so that the element at an offset becomes the first element.
    ///
    /// Uses `rotate(toStartAt:)`.
    ///
    /// - Parameters:
    ///   - values: The values to rotate.
    ///   - offset: The index of the element that becomes first, which is clamped to the valid range.
    /// - Returns: The rotated values.
    static func rotated(_ values: [Int], toStartAt offset: Int) -> [Int] {
        guard !values.isEmpty else {
            return values
        }

        let clampedOffset = min(max(offset, 0), values.count - 1)
        var rotatedValues = values

        rotatedValues.rotate(toStartAt: clampedOffset)

        return rotatedValues
    }
}
