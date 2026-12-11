//
//  AlgorithmsCombinatoricsSection.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows `combinations(ofCount:)` and `permutations(ofCount:)`.
struct AlgorithmsCombinatoricsSection: View {
    /// The number of letters in each combination or permutation.
    @State private var count = 2

    /// The letters that are combined and arranged.
    private let letters = "ABCD"

    var body: some View {
        Section("Combinations and Permutations") {
            Stepper("Choose \(count) of \(letters.count)", value: $count, in: 0...letters.count)

            let combinations = AlgorithmsDemo.combinations(of: letters, count: count)
            let permutations = AlgorithmsDemo.permutations(of: letters, count: count)

            LabeledContent("Combinations", value: "\(combinations.count)")

            Text(combinations.joined(separator: ", "))
                .font(.footnote)
                .foregroundStyle(.secondary)

            LabeledContent("Permutations", value: "\(permutations.count)")

            Text(permutations.joined(separator: ", "))
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    Form {
        AlgorithmsCombinatoricsSection()
    }
}
