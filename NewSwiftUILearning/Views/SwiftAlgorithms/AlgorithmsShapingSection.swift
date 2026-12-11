//
//  AlgorithmsShapingSection.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows `striding(by:)`, `adjacentPairs()`, `cycled()`, `interspersed(with:)`, and `indexed()`.
struct AlgorithmsShapingSection: View {
    /// The distance between the numbers kept by striding.
    @State private var step = 2

    /// The number of times the numbers are repeated.
    @State private var times = 2

    /// The numbers that are reshaped.
    private let numbers = [1, 4, 9, 16, 25, 36, 49]

    /// The words that are separated and indexed.
    private let words = ["apple", "banana", "cherry"]

    var body: some View {
        Section("Shaping Sequences") {
            Stepper("Step: \(step)", value: $step, in: 1...4)

            AlgorithmsRows(title: "striding(by: \(step)) of \(numbers)", rows: [AlgorithmsDemo.striding(numbers, by: step).description])

            AlgorithmsRows(title: "adjacentPairs() differences", rows: [AlgorithmsDemo.adjacentDifferences(numbers).description])

            Stepper("Times: \(times)", value: $times, in: 0...3)

            AlgorithmsRows(title: "cycled(times: \(times)) of [1, 2, 3]", rows: [AlgorithmsDemo.cycled([1, 2, 3], times: times).description])

            AlgorithmsRows(title: "cycled().prefix(8) of [1, 2, 3]", rows: [AlgorithmsDemo.cycledPrefix([1, 2, 3], length: 8).description])

            AlgorithmsRows(title: "interspersed(with: \"|\")", rows: [AlgorithmsDemo.interspersed(words, with: "|").joined(separator: " ")])

            AlgorithmsRows(title: "indexed()", rows: AlgorithmsDemo.indexed(words))
        }
    }
}

#Preview {
    Form {
        AlgorithmsShapingSection()
    }
}
