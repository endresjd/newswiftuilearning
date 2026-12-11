//
//  SwiftAlgorithmsExample.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows how to use the algorithms from the Swift Algorithms package.
///
/// Swift Algorithms adds sequence and collection algorithms that the standard library does not provide.
/// `import Algorithms` brings in all of them. The calls are collected in `AlgorithmsDemo`, and each
/// section view below presents one group of related algorithms.
///
/// 1. Combinatorics: `combinations(ofCount:)` and `permutations(ofCount:)`.
/// 2. Chunking: `chunks(ofCount:)`, `evenlyChunked(in:)`, `windows(ofCount:)`, `chunked(by:)`, and `chunked(on:)`.
/// 3. Uniqueness: `uniqued()`, `uniqued(on:)`, and `compacted()`.
/// 4. Shaping: `striding(by:)`, `adjacentPairs()`, `cycled()`, `interspersed(with:)`, and `indexed()`.
/// 5. Selecting: `min(count:)`, `max(count:)`, `minAndMax()`, `randomSample(count:)`, and `randomStableSample(count:)`.
/// 6. Partitioning: `stablePartition(by:)`, `partitioningIndex(where:)`, and `reductions(_:)`.
/// 7. Combining: `product(_:_:)` and `chain(_:_:)`.
/// 8. Trimming and rotating: `trimming(while:)` and `rotate(toStartAt:)`.
///
/// - Remark: Many of these algorithms are lazy. `chain`, `cycled`, `striding`, `adjacentPairs`, and `product`
///   return lightweight sequences that compute elements on demand, so `cycled()` can be infinite as long as
///   it is limited with `prefix(_:)`.
/// - Remark: `min(count:)` and `max(count:)` avoid sorting the whole collection, which is faster when
///   only a few values are needed.
/// - Remark: `partitioningIndex(where:)` uses a binary search, so the collection must already be partitioned.
/// - Remark: `chunked(on:)` and `chunked(by:)` only group adjacent elements. Sort first to gather all
///   matching elements.
/// - Experiment: Raise the combination count and compare the number of combinations with permutations.
/// - Experiment: Change the chunk size and notice that `chunks` pads nothing, `evenlyChunked` balances
///   sizes, and `windows` overlaps.
struct SwiftAlgorithmsExample: View {
    var body: some View {
        Form {
            AlgorithmsCombinatoricsSection()

            AlgorithmsChunkingSection()

            AlgorithmsUniqueSection()

            AlgorithmsShapingSection()

            AlgorithmsSelectionSection()

            AlgorithmsPartitionSection()

            AlgorithmsCombiningSection()

            AlgorithmsTrimmingSection()
        }
    }
}

#Preview {
    SwiftAlgorithmsExample()
}
