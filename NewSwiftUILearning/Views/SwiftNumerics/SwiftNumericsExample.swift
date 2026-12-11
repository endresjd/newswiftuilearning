//
//  SwiftNumericsExample.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows how to use the real and complex number APIs from the Swift Numerics package.
///
/// Swift Numerics adds the math functions and number types that the standard library does not provide.
/// `import Numerics` brings in both `RealModule` and `ComplexModule`. The calls are collected in
/// `NumericsDemo`, and each section view below presents one group of related APIs.
///
/// 1. Real functions: `sqrt`, `exp`, `log`, `sin`, `cos`, `tanh`, `pow`, `root`, `hypot`, and `atan2`.
/// 2. Precision: `expMinusOne(_:)` and `log(onePlus:)`.
/// 3. Special functions: `gamma`, `logGamma`, `erf`, and `erfc`.
/// 4. Generic programming: writing one function over the `Real` protocol.
/// 5. Complex arithmetic: `Complex<Double>` operators, `length`, `phase`, and `conjugate`.
/// 6. Complex functions: `Complex.exp`, `log`, `sqrt`, and `sin`, plus Euler's identity.
/// 7. Roots of unity: `Complex(length:phase:)`.
///
/// - Remark: The functions are static, as in `Double.sqrt(x)`, because they are requirements of the
///   `ElementaryFunctions` and `RealFunctions` protocols and therefore work for any conforming type.
/// - Remark: `expMinusOne` and `log(onePlus:)` avoid the rounding error of `exp(x) - 1` and `log(1 + x)`.
/// - Remark: Arguments outside a function's domain produce `nan` instead of a crash.
/// - Experiment: Raise the precision exponent and watch the naive result lose digits while the accurate
///   result stays correct.
/// - Experiment: Set `z` to `-1 + 0i` and compare `sqrt(z)` with the real `sqrt(-1)`, which is `nan`.
struct SwiftNumericsExample: View {
    var body: some View {
        Form {
            NumericsRealFunctionsSection()

            NumericsPrecisionSection()

            NumericsSpecialFunctionsSection()

            NumericsGenericSection()

            NumericsComplexArithmeticSection()

            NumericsComplexFunctionsSection()

            NumericsRootsOfUnitySection()
        }
    }
}

#Preview {
    SwiftNumericsExample()
}
