//
//  ResultBuilderExample.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 11/25/26.
//

import SwiftUI

/// Shows how to write a custom result builder, using an `Outline` of text lines instead of views.
///
/// `ViewBuilder` is a result builder, but any type can be one by marking it with `@resultBuilder`.
/// `OutlineBuilder` implements the methods that let a closure contain:
/// 1. Plain expressions - `buildExpression(_:)` turns strings, integers and nested outlines into lines.
/// 2. Multiple statements - `buildBlock(_:)` combines them.
/// 3. `if` - `buildOptional(_:)`.
/// 4. `if`/`else` - `buildEither(first:)` and `buildEither(second:)`.
/// 5. `for` - `buildArray(_:)`.
///
/// The controls change the values used inside the builder closure, and the result is rebuilt and shown.
///
/// - Remark: The builder closure has no `return`, and its statements are not executed as written.
///   The compiler rewrites them into calls to the builder's methods.
/// - Experiment: Remove `buildOptional(_:)` from `OutlineBuilder` and see the compiler reject the `if`.
struct ResultBuilderExample: View {
    /// Whether the optional section is included in the outline.
    @State private var details = true

    /// Whether the long form of the heading is used.
    @State private var longForm = false

    /// The number of numbered lines produced by the loop.
    @State private var count = 3

    var body: some View {
        let outline = makeOutline()

        Form {
            Toggle("Include details (if)", isOn: $details)

            Toggle("Long form (if/else)", isOn: $longForm)

            Stepper("Numbered lines (for): \(count)", value: $count, in: 1...6)

            Section("Result") {
                Text(outline.lines.joined(separator: "\n"))
                    .font(.system(.body, design: .monospaced))
            }
        }
    }

    /// Builds the outline from the current state with `OutlineBuilder`.
    ///
    /// - Returns: The outline that is displayed.
    func makeOutline() -> Outline {
        // The trailing closure is the `@OutlineBuilder content` parameter of `Outline.init(content:)`.
        // Its statements are rewritten by the compiler into `OutlineBuilder` method calls.
        Outline {
            "Result builder"

            if details {
                "Shown because the toggle is on"
            }

            if longForm {
                "Long form heading"
            } else {
                "Short heading"
            }

            for number in 1...count {
                number
            }

            Outline {
                "Nested outline"
                "Indented one level"
            }
        }
    }
}

#Preview {
    ResultBuilderExample()
}
