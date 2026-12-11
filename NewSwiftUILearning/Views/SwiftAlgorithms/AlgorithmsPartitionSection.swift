//
//  AlgorithmsPartitionSection.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows `stablePartition(by:)`, `partitioningIndex(where:)`, and `reductions(_:)`.
struct AlgorithmsPartitionSection: View {
    /// The smallest value that the binary search looks for.
    @State private var threshold = 40

    /// Numbers in no particular order.
    private let numbers = [5, 2, 8, 3, 6, 1, 4, 7]

    /// Numbers in ascending order, which a binary search requires.
    private let sortedNumbers = [10, 20, 30, 40, 50, 60, 70]

    var body: some View {
        Section("Partitioning and Reductions") {
            AlgorithmsRows(title: "stablePartition(by: isOdd) of \(numbers)", rows: [AlgorithmsDemo.evensThenOdds(numbers).description])

            Stepper("Threshold: \(threshold)", value: $threshold, in: 0...80, step: 5)

            let index = AlgorithmsDemo.firstIndex(in: sortedNumbers, atLeast: threshold)

            LabeledContent("partitioningIndex in \(sortedNumbers.description)", value: "\(index)")

            AlgorithmsRows(title: "reductions(+) running totals of \(numbers)", rows: [AlgorithmsDemo.runningTotals(numbers).description])
        }
    }
}

#Preview {
    Form {
        AlgorithmsPartitionSection()
    }
}
