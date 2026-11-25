//
//  Outline.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 11/25/26.
//

import Foundation

/// A list of text lines that is created with the `OutlineBuilder` result builder.
struct Outline {
    /// The lines of the outline, in order.
    let lines: [String]

    /// Creates an outline from a builder closure.
    ///
    /// - Parameter content: A closure whose statements are combined by `OutlineBuilder`.
    init(@OutlineBuilder content: () -> [String]) {
        lines = content()
    }
}
