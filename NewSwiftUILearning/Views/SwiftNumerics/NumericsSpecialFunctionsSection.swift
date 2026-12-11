//
//  NumericsSpecialFunctionsSection.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows `gamma`, `logGamma`, `erf`, and `erfc`.
struct NumericsSpecialFunctionsSection: View {
    /// The argument passed to each function.
    @State private var x = 5.0

    var body: some View {
        Section("Special Functions") {
            Stepper("x: \(NumericsDemo.format(x))", value: $x, in: -2...20, step: 0.5)

            AlgorithmsRows(title: "Double.gamma(x), Double.erf(x), and others", rows: NumericsDemo.specialFunctions(for: x))
        }
    }
}

#Preview {
    Form {
        NumericsSpecialFunctionsSection()
    }
}
