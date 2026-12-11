//
//  AlgorithmsDemoTests.swift
//  NewSwiftUILearningTests
//
//  Created by Endres, John on 12/11/26.
//

import Testing
@testable import NewSwiftUILearning

@Suite("Algorithms Demo Tests")
struct AlgorithmsDemoTests {
    @Test("Combinations ignore order")
    @MainActor
    func combinations() {
        let result = AlgorithmsDemo.combinations(of: "ABC", count: 2)

        #expect(result == ["AB", "AC", "BC"])
    }

    @Test("Permutations respect order")
    @MainActor
    func permutations() {
        let result = AlgorithmsDemo.permutations(of: "ABC", count: 2)

        #expect(result.count == 6)
        #expect(result.contains("BA"))
    }

    @Test("Negative combination count returns nothing")
    @MainActor
    func negativeCombinationCount() {
        #expect(AlgorithmsDemo.combinations(of: "ABC", count: -1).isEmpty)
        #expect(AlgorithmsDemo.permutations(of: "ABC", count: -1).isEmpty)
    }

    @Test("Chunks leave a shorter final chunk")
    @MainActor
    func chunks() {
        let result = AlgorithmsDemo.chunks(of: [1, 2, 3, 4, 5], size: 2)

        #expect(result == [[1, 2], [3, 4], [5]])
    }

    @Test("Zero sized chunks, windows, and chunk counts return nothing")
    @MainActor
    func zeroSizes() {
        #expect(AlgorithmsDemo.chunks(of: [1, 2], size: 0).isEmpty)
        #expect(AlgorithmsDemo.windows(of: [1, 2], size: 0).isEmpty)
        #expect(AlgorithmsDemo.evenlyChunked([1, 2], in: 0).isEmpty)
        #expect(AlgorithmsDemo.striding([1, 2], by: 0).isEmpty)
    }

    @Test("Evenly chunked sizes differ by at most one")
    @MainActor
    func evenlyChunked() {
        let result = AlgorithmsDemo.evenlyChunked([1, 2, 3, 4, 5, 6, 7], in: 3)
        let sizes = result.map { chunk in
            chunk.count
        }

        #expect(result.count == 3)
        let spread = (sizes.max() ?? 0) - (sizes.min() ?? 0)

        #expect(spread <= 1)
    }

    @Test("Windows overlap")
    @MainActor
    func windows() {
        let result = AlgorithmsDemo.windows(of: [1, 2, 3, 4], size: 2)

        #expect(result == [[1, 2], [2, 3], [3, 4]])
    }

    @Test("Ascending runs split where the order drops")
    @MainActor
    func ascendingRuns() {
        let result = AlgorithmsDemo.ascendingRuns(in: [1, 2, 1, 3])

        #expect(result == [[1, 2], [1, 3]])
    }

    @Test("Words group by adjacent length")
    @MainActor
    func groupedByLength() {
        let result = AlgorithmsDemo.groupedByLength(["to", "be", "cat"])

        #expect(result == ["2: to, be", "3: cat"])
    }

    @Test("Uniqued keeps the first occurrence")
    @MainActor
    func uniqued() {
        #expect(AlgorithmsDemo.uniqued([3, 1, 3, 2, 1]) == [3, 1, 2])
        #expect(AlgorithmsDemo.uniquedIgnoringCase(["Swift", "swift", "Rust"]) == ["Swift", "Rust"])
    }

    @Test("Compacted removes nil values")
    @MainActor
    func compacted() {
        #expect(AlgorithmsDemo.compacted([1, nil, 3]) == [1, 3])
    }

    @Test("Striding keeps every n-th value")
    @MainActor
    func striding() {
        #expect(AlgorithmsDemo.striding([1, 2, 3, 4, 5], by: 2) == [1, 3, 5])
    }

    @Test("Adjacent differences compare neighbors")
    @MainActor
    func adjacentDifferences() {
        #expect(AlgorithmsDemo.adjacentDifferences([1, 4, 9]) == [3, 5])
    }

    @Test("Cycled repeats values")
    @MainActor
    func cycled() {
        #expect(AlgorithmsDemo.cycled([1, 2], times: 3) == [1, 2, 1, 2, 1, 2])
        #expect(AlgorithmsDemo.cycledPrefix([1, 2, 3], length: 5) == [1, 2, 3, 1, 2])
        #expect(AlgorithmsDemo.cycledPrefix([], length: 5).isEmpty)
    }

    @Test("Interspersed places separators between elements")
    @MainActor
    func interspersed() {
        #expect(AlgorithmsDemo.interspersed(["a", "b", "c"], with: "-") == ["a", "-", "b", "-", "c"])
    }

    @Test("Indexed pairs elements with positions")
    @MainActor
    func indexed() {
        #expect(AlgorithmsDemo.indexed(["a", "b"]) == ["0: a", "1: b"])
    }

    @Test("Smallest and largest values are ordered")
    @MainActor
    func smallestAndLargest() {
        let values = [5, 1, 9, 3]

        #expect(AlgorithmsDemo.smallest(values, count: 2) == [1, 3])
        #expect(AlgorithmsDemo.largest(values, count: 2) == [5, 9])
        #expect(AlgorithmsDemo.smallest(values, count: -1).isEmpty)
    }

    @Test("Min and max are found together")
    @MainActor
    func minAndMax() {
        let result = AlgorithmsDemo.minAndMax([5, 1, 9, 3])

        #expect(result?.min == 1)
        #expect(result?.max == 9)
        #expect(AlgorithmsDemo.minAndMax([]) == nil)
    }

    @Test("Random samples have the requested size and come from the source")
    @MainActor
    func randomSamples() {
        let values = [1, 2, 3, 4, 5, 6]
        let sample = AlgorithmsDemo.randomSample(values, count: 3)
        let stableSample = AlgorithmsDemo.randomStableSample(values, count: 3)

        #expect(sample.count == 3)
        #expect(Set(sample).isSubset(of: Set(values)))
        #expect(stableSample == stableSample.sorted())
        #expect(AlgorithmsDemo.randomSample(values, count: -1).isEmpty)
    }

    @Test("Stable partition puts evens first and preserves order")
    @MainActor
    func evensThenOdds() {
        #expect(AlgorithmsDemo.evensThenOdds([5, 2, 8, 3, 6, 1]) == [2, 8, 6, 5, 3, 1])
    }

    @Test("Partitioning index finds the threshold position")
    @MainActor
    func firstIndex() {
        let sorted = [10, 20, 30, 40]

        #expect(AlgorithmsDemo.firstIndex(in: sorted, atLeast: 25) == 2)
        #expect(AlgorithmsDemo.firstIndex(in: sorted, atLeast: 100) == 4)
    }

    @Test("Running totals accumulate")
    @MainActor
    func runningTotals() {
        #expect(AlgorithmsDemo.runningTotals([1, 2, 3, 4]) == [1, 3, 6, 10])
    }

    @Test("Product pairs every element")
    @MainActor
    func product() {
        let result = AlgorithmsDemo.product(["S", "M"], ["Red", "Blue"])

        #expect(result == ["S Red", "S Blue", "M Red", "M Blue"])
    }

    @Test("Chain joins sequences")
    @MainActor
    func chained() {
        #expect(AlgorithmsDemo.chained([1, 2], [3]) == [1, 2, 3])
    }

    @Test("Trimming removes surrounding whitespace only")
    @MainActor
    func trimmed() {
        #expect(AlgorithmsDemo.trimmed("  hi there \n") == "hi there")
    }

    @Test("Rotating starts at the offset and clamps it")
    @MainActor
    func rotated() {
        #expect(AlgorithmsDemo.rotated([1, 2, 3, 4], toStartAt: 1) == [2, 3, 4, 1])
        #expect(AlgorithmsDemo.rotated([1, 2, 3, 4], toStartAt: 99) == [4, 1, 2, 3])
        #expect(AlgorithmsDemo.rotated([], toStartAt: 1).isEmpty)
    }
}
