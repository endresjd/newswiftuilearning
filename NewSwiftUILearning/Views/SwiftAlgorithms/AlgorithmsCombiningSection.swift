//
//  AlgorithmsCombiningSection.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows `product(_:_:)` and `chain(_:_:)`.
struct AlgorithmsCombiningSection: View {
    /// The sizes that are paired with every color.
    private let sizes = ["S", "M", "L"]

    /// The colors that are paired with every size.
    private let colors = ["Red", "Blue"]

    var body: some View {
        Section("Combining Sequences") {
            AlgorithmsRows(title: "product(sizes, colors)", rows: [AlgorithmsDemo.product(sizes, colors).joined(separator: ", ")])

            AlgorithmsRows(title: "chain([1, 2, 3], [10, 20])", rows: [AlgorithmsDemo.chained([1, 2, 3], [10, 20]).description])
        }
    }
}

#Preview {
    Form {
        AlgorithmsCombiningSection()
    }
}
