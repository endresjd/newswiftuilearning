//
//  AlgorithmsSelectionSection.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows `min(count:)`, `max(count:)`, `minAndMax()`, `randomSample(count:)`, and `randomStableSample(count:)`.
struct AlgorithmsSelectionSection: View {
    /// The number of values to select.
    @State private var count = 3

    /// The values most recently drawn with `randomSample(count:)`.
    @State private var sample: [Int] = []

    /// The values most recently drawn with `randomStableSample(count:)`.
    @State private var stableSample: [Int] = []

    /// The scores that are searched.
    private let scores = [42, 7, 93, 18, 66, 3, 81, 25, 50]

    var body: some View {
        Section("Selecting") {
            Stepper("Count: \(count)", value: $count, in: 0...scores.count)

            AlgorithmsRows(title: "min(count: \(count)) of \(scores)", rows: [AlgorithmsDemo.smallest(scores, count: count).description])

            AlgorithmsRows(title: "max(count: \(count))", rows: [AlgorithmsDemo.largest(scores, count: count).description])

            if let extremes = AlgorithmsDemo.minAndMax(scores) {
                LabeledContent("minAndMax()", value: "\(extremes.min) and \(extremes.max)")
            }

            AlgorithmsRows(title: "randomSample(count: \(count))", rows: [sample.description])

            AlgorithmsRows(title: "randomStableSample(count: \(count))", rows: [stableSample.description])

            Button("Draw Samples") {
                sample = AlgorithmsDemo.randomSample(scores, count: count)
                stableSample = AlgorithmsDemo.randomStableSample(scores, count: count)
            }
            .buttonStyle(.bordered)
        }
    }
}

#Preview {
    Form {
        AlgorithmsSelectionSection()
    }
}
