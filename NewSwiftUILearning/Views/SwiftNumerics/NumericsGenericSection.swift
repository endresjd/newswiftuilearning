//
//  NumericsGenericSection.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows one generic function over `Real` that runs with both `Float` and `Double`.
struct NumericsGenericSection: View {
    /// The point at which the density is evaluated.
    @State private var x = 1.0

    var body: some View {
        Section("Generic Over Real") {
            Stepper("x: \(NumericsDemo.format(x))", value: $x, in: -4...4, step: 0.5)

            AlgorithmsRows(title: "gaussian(x, mean: 0, deviation: 1)", rows: NumericsDemo.gaussianComparison(x: x))
        }
    }
}

#Preview {
    Form {
        NumericsGenericSection()
    }
}
