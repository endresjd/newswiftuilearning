//
//  NumericsComplexArithmeticSection.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import Numerics
import SwiftUI

/// Shows complex addition, multiplication, division, length, phase, and conjugate.
struct NumericsComplexArithmeticSection: View {
    /// The first complex number.
    @State private var lhs = Complex<Double>(1, 2)

    /// The second complex number.
    @State private var rhs = Complex<Double>(3, 4)

    var body: some View {
        Section("Complex Arithmetic") {
            NumericsComplexInput(title: "z", value: $lhs)

            NumericsComplexInput(title: "w", value: $rhs)

            AlgorithmsRows(title: "Complex<Double> operators", rows: NumericsDemo.complexArithmetic(lhs, rhs))

            AlgorithmsRows(title: "Properties of z", rows: NumericsDemo.complexProperties(of: lhs))
        }
    }
}

#Preview {
    Form {
        NumericsComplexArithmeticSection()
    }
}
