//
//  NumericsRootsOfUnitySection.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows the roots of unity built with `Complex(length:phase:)`.
struct NumericsRootsOfUnitySection: View {
    /// The number of roots to generate.
    @State private var count = 4

    var body: some View {
        Section("Roots of Unity") {
            Stepper("Roots: \(count)", value: $count, in: 1...8)

            let roots = NumericsDemo.rootsOfUnity(count: count)

            let rows = roots.map { root in
                NumericsDemo.format(root)
            }

            AlgorithmsRows(title: "Complex(length: 1, phase: 2πk / \(count))", rows: rows)
        }
    }
}

#Preview {
    Form {
        NumericsRootsOfUnitySection()
    }
}
