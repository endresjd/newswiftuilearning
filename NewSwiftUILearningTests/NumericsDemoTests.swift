//
//  NumericsDemoTests.swift
//  NewSwiftUILearningTests
//
//  Created by Endres, John on 12/11/26.
//

import Numerics
import Testing
@testable import NewSwiftUILearning

@Suite("Numerics Demo Tests")
struct NumericsDemoTests {
    @Test("Real functions evaluate known values")
    @MainActor
    func realFunctions() {
        let lines = NumericsDemo.realFunctions(for: 4)

        #expect(lines.contains("sqrt(x) = 2"))
        #expect(lines.contains("pow(x, 3) = 64"))
        #expect(lines.contains("root(x, 3) = 1.5874"))
    }

    @Test("Square root of a negative number is not a number")
    @MainActor
    func negativeSquareRoot() {
        let lines = NumericsDemo.realFunctions(for: -1)

        #expect(lines.contains("sqrt(x) = nan"))
    }

    @Test("expMinusOne keeps precision that the naive form loses")
    @MainActor
    func expMinusOnePrecision() {
        let result = NumericsDemo.expMinusOneComparison(x: 1e-15)

        #expect(abs(result.accurate - 1e-15) < 1e-27)
        #expect(abs(result.naive - 1e-15) > 1e-17)
    }

    @Test("log onePlus keeps precision that the naive form loses")
    @MainActor
    func logOnePlusPrecision() {
        let result = NumericsDemo.logOnePlusComparison(x: 1e-15)

        #expect(abs(result.accurate - 1e-15) < 1e-27)
        #expect(abs(result.naive - 1e-15) > 1e-17)
    }

    @Test("Special functions evaluate known values")
    @MainActor
    func specialFunctions() {
        #expect(abs(Double.gamma(5) - 24) < 1e-9)
        #expect(abs(Double.erf(0)) < 1e-12)

        let lines = NumericsDemo.specialFunctions(for: 1)

        #expect(lines.contains("logGamma(x) = 0"))
    }

    @Test("Gaussian density at the mean matches the closed form")
    @MainActor
    func gaussianAtMean() {
        let double = NumericsDemo.gaussian(0.0, mean: 0, deviation: 1)
        let single = NumericsDemo.gaussian(Float(0), mean: 0, deviation: 1)

        #expect(abs(double - 0.3989422804) < 1e-9)
        #expect(abs(single - 0.3989423) < 1e-6)
    }

    @Test("Gaussian density with a non positive deviation is not a number")
    @MainActor
    func gaussianInvalidDeviation() {
        let result = NumericsDemo.gaussian(0.0, mean: 0, deviation: 0)

        #expect(result.isNaN)
    }

    @Test("Gaussian comparison returns a line for each type")
    @MainActor
    func gaussianComparison() {
        let lines = NumericsDemo.gaussianComparison(x: 0)

        #expect(lines.count == 2)
        #expect(lines[0].hasPrefix("Float = "))
        #expect(lines[1].hasPrefix("Double = "))
    }

    @Test("Complex sum and product match hand calculation")
    @MainActor
    func complexSumAndProduct() {
        let lhs = Complex<Double>(1, 2)
        let rhs = Complex<Double>(3, 4)

        #expect(NumericsDemo.sum(lhs, rhs) == Complex(4, 6))
        #expect(NumericsDemo.product(lhs, rhs) == Complex(-5, 10))
    }

    @Test("Complex quotient matches hand calculation")
    @MainActor
    func complexQuotient() throws {
        let result = try #require(NumericsDemo.quotient(Complex(1, 2), Complex(3, 4)))

        #expect(abs(result.real - 0.44) < 1e-12)
        #expect(abs(result.imaginary - 0.08) < 1e-12)
    }

    @Test("Complex division by zero returns nothing")
    @MainActor
    func complexDivisionByZero() {
        let result = NumericsDemo.quotient(Complex(1, 2), .zero)
        let lines = NumericsDemo.complexArithmetic(Complex(1, 2), .zero)

        #expect(result == nil)
        #expect(lines.contains("z / w = undefined"))
    }

    @Test("Complex properties report length, phase, and conjugate")
    @MainActor
    func complexProperties() {
        let lines = NumericsDemo.complexProperties(of: Complex(3, 4))

        #expect(lines[0] == "length = 5")
        #expect(lines[2] == "conjugate = 3 - 4i")
    }

    @Test("Complex square root of negative one is the imaginary unit")
    @MainActor
    func complexSquareRoot() {
        let lines = NumericsDemo.complexFunctions(of: Complex(-1, 0))

        #expect(lines.contains("sqrt(z) = 0 + 1i"))
    }

    @Test("Euler identity is zero within rounding error")
    @MainActor
    func eulerIdentity() {
        let result = NumericsDemo.eulerIdentity()

        #expect(abs(result.real) < 1e-15)
        #expect(abs(result.imaginary) < 1e-15)
    }

    @Test("Roots of unity are evenly spaced and sum to zero")
    @MainActor
    func rootsOfUnity() {
        let roots = NumericsDemo.rootsOfUnity(count: 4)
        let total = roots.reduce(Complex<Double>.zero) { partial, root in
            partial + root
        }

        #expect(roots.count == 4)
        #expect(roots[0] == .one)
        #expect(abs(total.real) < 1e-12)
        #expect(abs(total.imaginary) < 1e-12)
    }

    @Test("Non positive root counts return nothing")
    @MainActor
    func rootsOfUnityInvalidCount() {
        #expect(NumericsDemo.rootsOfUnity(count: 0).isEmpty)
        #expect(NumericsDemo.rootsOfUnity(count: -3).isEmpty)
    }

    @Test("Formatting handles negative imaginary parts")
    @MainActor
    func formatting() {
        #expect(NumericsDemo.format(2.0) == "2")
        #expect(NumericsDemo.format(Complex<Double>(1, -2)) == "1 - 2i")
    }
}
