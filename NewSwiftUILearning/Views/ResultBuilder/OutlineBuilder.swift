//
//  OutlineBuilder.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 11/25/26.
//

import Foundation

/// A result builder that assembles lines of text for an `Outline`.
///
/// Each builder method handles one piece of Swift syntax that is allowed in a builder closure.
///
/// - SeeAlso: [resultBuilder](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/attributes/#resultBuilder) in The Swift Programming Language.
@resultBuilder
enum OutlineBuilder {
    /// Converts a string expression into a single line.
    ///
    /// - Parameter line: The string written in the builder closure.
    /// - Returns: An array containing the line.
    static func buildExpression(_ line: String) -> [String] {
        [line]
    }

    /// Converts an integer expression into a numbered line.
    ///
    /// - Parameter number: The integer written in the builder closure.
    /// - Returns: An array containing the formatted line.
    static func buildExpression(_ number: Int) -> [String] {
        ["#\(number)"]
    }

    /// Converts a nested outline into lines that are indented one level.
    ///
    /// - Parameter outline: The nested outline written in the builder closure.
    /// - Returns: The nested lines with a leading indent.
    static func buildExpression(_ outline: Outline) -> [String] {
        outline.lines.map { line in
            "    " + line
        }
    }

    /// Combines every statement in a builder closure into one array of lines.
    ///
    /// - Parameter components: The lines produced by each statement.
    /// - Returns: All of the lines in order.
    static func buildBlock(_ components: [String]...) -> [String] {
        components.flatMap { component in
            component
        }
    }

    /// Handles an `if` statement without an `else`.
    ///
    /// - Parameter component: The lines from the `if` body, or `nil` when the condition is false.
    /// - Returns: The lines from the body, or no lines.
    static func buildOptional(_ component: [String]?) -> [String] {
        component ?? []
    }

    /// Handles the `if` branch of an `if`/`else` statement.
    ///
    /// - Parameter component: The lines from the `if` body.
    /// - Returns: The lines from the body.
    static func buildEither(first component: [String]) -> [String] {
        component
    }

    /// Handles the `else` branch of an `if`/`else` statement.
    ///
    /// - Parameter component: The lines from the `else` body.
    /// - Returns: The lines from the body.
    static func buildEither(second component: [String]) -> [String] {
        component
    }

    /// Handles a `for` loop by combining the lines from every iteration.
    ///
    /// - Parameter components: The lines produced by each iteration.
    /// - Returns: All of the lines in order.
    static func buildArray(_ components: [[String]]) -> [String] {
        components.flatMap { component in
            component
        }
    }
}
