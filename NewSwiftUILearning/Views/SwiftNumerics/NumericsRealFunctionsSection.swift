//
//  NumericsRealFunctionsSection.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows the `Real` protocol functions such as `sqrt`, `exp`, `log`, `pow`, `root`, `hypot`, and `atan2`.
struct NumericsRealFunctionsSection: View {
    /// The argument passed to each function.
    @State private var x = 2.0

    var body: some View {
        Section("Real Functions") {
            Stepper("x: \(NumericsDemo.format(x))", value: $x, in: -5...10, step: 0.5)

            AlgorithmsRows(title: "Double.sqrt(x), Double.exp(x), and others", rows: NumericsDemo.realFunctions(for: x))
        }
    }
}

#Preview {
    Form {
        NumericsRealFunctionsSection()
    }
}
