//
//  NumericsComplexFunctionsSection.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import Numerics
import SwiftUI

/// Shows complex `exp`, `log`, `sqrt`, and `sin`, plus Euler's identity.
struct NumericsComplexFunctionsSection: View {
    /// The complex number passed to each function.
    @State private var value = Complex<Double>(-1, 0)

    var body: some View {
        Section("Complex Functions") {
            NumericsComplexInput(title: "z", value: $value)

            AlgorithmsRows(title: "Complex<Double>.exp(z), Complex<Double>.sqrt(z), and others", rows: NumericsDemo.complexFunctions(of: value))

            AlgorithmsRows(title: "exp(iπ) + 1, which is exactly zero in theory", rows: [NumericsDemo.format(NumericsDemo.eulerIdentity())])
        }
    }
}

#Preview {
    Form {
        NumericsComplexFunctionsSection()
    }
}
