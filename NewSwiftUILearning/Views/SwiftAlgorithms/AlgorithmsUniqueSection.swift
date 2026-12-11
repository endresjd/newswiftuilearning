//
//  AlgorithmsUniqueSection.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows `uniqued()`, `uniqued(on:)`, and `compacted()`.
struct AlgorithmsUniqueSection: View {
    /// Numbers that may contain duplicates.
    @State private var numbers = [3, 1, 3, 2, 1]

    /// Words that differ only by case.
    private let words = ["Swift", "swift", "SwiftUI", "Rust", "RUST", "swiftui"]

    /// Optional values with gaps.
    private let optionals: [Int?] = [1, nil, 3, nil, 5]

    var body: some View {
        Section("Unique and Compacted") {
            AlgorithmsRows(title: "Original", rows: [numbers.description])

            AlgorithmsRows(title: "uniqued()", rows: [AlgorithmsDemo.uniqued(numbers).description])

            HStack {
                Button("Add Random") {
                    numbers.append(Int.random(in: 1...5))
                }

                Button("Reset") {
                    numbers = [3, 1, 3, 2, 1]
                }
            }
            .buttonStyle(.bordered)

            AlgorithmsRows(title: "uniqued(on: lowercased) from \(words)", rows: [AlgorithmsDemo.uniquedIgnoringCase(words).description])

            AlgorithmsRows(title: "compacted() from \(optionals)", rows: [AlgorithmsDemo.compacted(optionals).description])
        }
    }
}

#Preview {
    Form {
        AlgorithmsUniqueSection()
    }
}
