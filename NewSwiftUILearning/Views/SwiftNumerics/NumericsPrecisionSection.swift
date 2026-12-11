//
//  NumericsPrecisionSection.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows how `expMinusOne` and `log(onePlus:)` stay accurate for small values.
struct NumericsPrecisionSection: View {
    /// The negative power of ten used for the small value.
    @State private var exponent = 15

    var body: some View {
        Section("Precision for Small Values") {
            Stepper("x = 10^-\(exponent)", value: $exponent, in: 1...16)

            let x = Double.pow(10, -exponent)
            let expResult = NumericsDemo.expMinusOneComparison(x: x)
            let logResult = NumericsDemo.logOnePlusComparison(x: x)

            AlgorithmsRows(
                title: "expMinusOne(x) compared with exp(x) - 1",
                rows: [
                    "accurate = \(NumericsDemo.format(expResult.accurate))",
                    "naive = \(NumericsDemo.format(expResult.naive))",
                ]
            )

            AlgorithmsRows(
                title: "log(onePlus: x) compared with log(1 + x)",
                rows: [
                    "accurate = \(NumericsDemo.format(logResult.accurate))",
                    "naive = \(NumericsDemo.format(logResult.naive))",
                ]
            )
        }
    }
}

#Preview {
    Form {
        NumericsPrecisionSection()
    }
}
