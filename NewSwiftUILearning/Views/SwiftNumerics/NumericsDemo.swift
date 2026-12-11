//
//  NumericsDemo.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import Foundation
import Numerics

/// Pure functions that wrap the real and complex number APIs from the Swift Numerics package.
///
/// Each function exposes one idea so that the views stay simple and the results can be unit tested.
/// Operations that would be a programmer error, such as dividing by zero, return `nil` or an empty result.
enum NumericsDemo {
    // MARK: - Formatting

    /// Formats a real number with six significant digits.
    ///
    /// - Parameter value: The number to format.
    /// - Returns: The formatted text, such as `2` or `1.11022e-15`.
    static func format(_ value: Double) -> String {
        String(format: "%.6g", value)
    }

    /// Formats a complex number as `a + bi`.
    ///
    /// - Parameter value: The complex number to format.
    /// - Returns: The formatted text, such as `1 - 2i`.
    static func format(_ value: Complex<Double>) -> String {
        let realText = format(value.real)
        let imaginaryText = format(abs(value.imaginary))
        let sign = value.imaginary < 0 ? "-" : "+"

        return "\(realText) \(sign) \(imaginaryText)i"
    }

    // MARK: - Real functions

    /// Evaluates common elementary and real functions through the `Real` protocol.
    ///
    /// Uses static functions such as `Double.sqrt(_:)`, `Double.exp(_:)`, and `Double.atan2(y:x:)`.
    /// Arguments outside a function's domain produce `nan` rather than a crash.
    ///
    /// - Parameter x: The argument.
    /// - Returns: One line of text per function.
    static func realFunctions(for x: Double) -> [String] {
        [
            "sqrt(x) = \(format(Double.sqrt(x)))",
            "exp(x) = \(format(Double.exp(x)))",
            "log(x) = \(format(Double.log(x)))",
            "sin(x) = \(format(Double.sin(x)))",
            "cos(x) = \(format(Double.cos(x)))",
            "tanh(x) = \(format(Double.tanh(x)))",
            "pow(x, 3) = \(format(Double.pow(x, 3)))",
            "root(x, 3) = \(format(Double.root(x, 3)))",
            "hypot(x, 1) = \(format(Double.hypot(x, 1)))",
            "atan2(y: x, x: 1) = \(format(Double.atan2(y: x, x: 1)))",
        ]
    }

    // MARK: - Precision

    /// Compares `expMinusOne(_:)` with the naive `exp(x) - 1`.
    ///
    /// For very small `x`, `exp(x)` rounds to a value so close to 1 that the subtraction loses
    /// most of the significant digits.
    ///
    /// - Parameter x: A value close to zero.
    /// - Returns: The accurate result and the naive result.
    static func expMinusOneComparison(x: Double) -> (accurate: Double, naive: Double) {
        (accurate: Double.expMinusOne(x), naive: Double.exp(x) - 1)
    }

    /// Compares `log(onePlus:)` with the naive `log(1 + x)`.
    ///
    /// For very small `x`, `1 + x` rounds before the logarithm is taken, which loses precision.
    ///
    /// - Parameter x: A value close to zero.
    /// - Returns: The accurate result and the naive result.
    static func logOnePlusComparison(x: Double) -> (accurate: Double, naive: Double) {
        (accurate: Double.log(onePlus: x), naive: Double.log(1 + x))
    }

    // MARK: - Special functions

    /// Evaluates the gamma function, its logarithm, and the error functions.
    ///
    /// - Parameter x: The argument.
    /// - Returns: One line of text per function.
    static func specialFunctions(for x: Double) -> [String] {
        [
            "gamma(x) = \(format(Double.gamma(x)))",
            "logGamma(x) = \(format(Double.logGamma(x)))",
            "erf(x) = \(format(Double.erf(x)))",
            "erfc(x) = \(format(Double.erfc(x)))",
        ]
    }

    // MARK: - Generic programming

    /// Evaluates the normal distribution density using any type that conforms to `Real`.
    ///
    /// The same code runs for `Float`, `Double`, and any other `Real` type.
    ///
    /// - Parameters:
    ///   - x: The point at which to evaluate the density.
    ///   - mean: The center of the distribution.
    ///   - deviation: The standard deviation, which must be positive.
    /// - Returns: The density, or `nan` when `deviation` is not positive.
    static func gaussian<T: Real>(_ x: T, mean: T, deviation: T) -> T {
        guard deviation > 0 else {
            return T.nan
        }

        let offset = x - mean
        let exponent = -(offset * offset) / (2 * deviation * deviation)
        let scale = deviation * T.sqrt(2 * T.pi)

        return T.exp(exponent) / scale
    }

    /// Evaluates the standard normal density as a `Float` and as a `Double`.
    ///
    /// - Parameter x: The point at which to evaluate the density.
    /// - Returns: One line of text for each floating point type.
    static func gaussianComparison(x: Double) -> [String] {
        let single = gaussian(Float(x), mean: 0, deviation: 1)
        let double = gaussian(x, mean: 0, deviation: 1)

        return [
            "Float = \(single)",
            "Double = \(double)",
        ]
    }

    // MARK: - Complex arithmetic

    /// Adds two complex numbers.
    ///
    /// - Parameters:
    ///   - lhs: The first number.
    ///   - rhs: The second number.
    /// - Returns: The sum.
    static func sum(_ lhs: Complex<Double>, _ rhs: Complex<Double>) -> Complex<Double> {
        lhs + rhs
    }

    /// Multiplies two complex numbers.
    ///
    /// - Parameters:
    ///   - lhs: The first number.
    ///   - rhs: The second number.
    /// - Returns: The product.
    static func product(_ lhs: Complex<Double>, _ rhs: Complex<Double>) -> Complex<Double> {
        lhs * rhs
    }

    /// Divides one complex number by another.
    ///
    /// - Parameters:
    ///   - lhs: The dividend.
    ///   - rhs: The divisor.
    /// - Returns: The quotient, or `nil` when `rhs` is zero.
    static func quotient(_ lhs: Complex<Double>, _ rhs: Complex<Double>) -> Complex<Double>? {
        guard rhs != .zero else {
            return nil
        }

        return lhs / rhs
    }

    /// Describes the sum, product, and quotient of two complex numbers.
    ///
    /// - Parameters:
    ///   - lhs: The first number.
    ///   - rhs: The second number.
    /// - Returns: One line of text per operation.
    static func complexArithmetic(_ lhs: Complex<Double>, _ rhs: Complex<Double>) -> [String] {
        let quotientText =
            quotient(lhs, rhs)
            .map { result in
                format(result)
            }

        return [
            "z + w = \(format(sum(lhs, rhs)))",
            "z * w = \(format(product(lhs, rhs)))",
            "z / w = \(quotientText ?? "undefined")",
        ]
    }

    /// Describes the length, phase, and conjugate of a complex number.
    ///
    /// - Parameter value: The complex number.
    /// - Returns: One line of text per property.
    static func complexProperties(of value: Complex<Double>) -> [String] {
        [
            "length = \(format(value.length))",
            "phase = \(format(value.phase)) rad",
            "conjugate = \(format(value.conjugate))",
        ]
    }

    // MARK: - Complex functions

    /// Evaluates elementary functions for a complex number.
    ///
    /// Uses the `Complex` static functions `exp`, `log`, `sqrt`, and `sin`.
    ///
    /// - Parameter value: The complex number.
    /// - Returns: One line of text per function.
    static func complexFunctions(of value: Complex<Double>) -> [String] {
        [
            "exp(z) = \(format(Complex<Double>.exp(value)))",
            "log(z) = \(format(Complex<Double>.log(value)))",
            "sqrt(z) = \(format(Complex<Double>.sqrt(value)))",
            "sin(z) = \(format(Complex<Double>.sin(value)))",
        ]
    }

    /// Evaluates Euler's identity, `exp(iπ) + 1`.
    ///
    /// The exact answer is zero. The floating point result has a tiny imaginary part.
    ///
    /// - Returns: The computed value of `exp(iπ) + 1`.
    static func eulerIdentity() -> Complex<Double> {
        Complex<Double>.exp(Complex(0, Double.pi)) + Complex.one
    }

    /// Returns the complex roots of unity, which are the solutions of `z^n = 1`.
    ///
    /// Built with `Complex(length:phase:)`, the roots are evenly spaced on the unit circle.
    ///
    /// - Parameter count: The number of roots, which must be positive.
    /// - Returns: The roots, or an empty array when `count` is not positive.
    static func rootsOfUnity(count: Int) -> [Complex<Double>] {
        guard count > 0 else {
            return []
        }

        let step = 2 * Double.pi / Double(count)

        return
            (0..<count)
            .map { index in
                Complex<Double>(length: 1, phase: step * Double(index))
            }
    }
}
