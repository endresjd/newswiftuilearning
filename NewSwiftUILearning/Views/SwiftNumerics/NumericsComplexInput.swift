//
//  NumericsComplexInput.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import Numerics
import SwiftUI

/// Steppers that edit the real and imaginary parts of a complex number.
struct NumericsComplexInput: View {
    /// The name shown above the steppers.
    let title: String

    /// The complex number being edited.
    @Binding var value: Complex<Double>

    var body: some View {
        VStack(alignment: .leading) {
            Text("\(title) = \(NumericsDemo.format(value))")
                .font(.body.monospaced())

            Stepper("Real: \(NumericsDemo.format(value.real))", value: $value.real, in: -5...5, step: 0.5)

            Stepper("Imaginary: \(NumericsDemo.format(value.imaginary))", value: $value.imaginary, in: -5...5, step: 0.5)
        }
    }
}

#Preview {
    @Previewable @State var value = Complex<Double>(1, 2)

    Form {
        NumericsComplexInput(title: "z", value: $value)
    }
}
