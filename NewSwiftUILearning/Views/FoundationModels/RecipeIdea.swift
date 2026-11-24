//
//  RecipeIdea.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/24/26.
//

import FoundationModels

/// A recipe idea that the on-device language model fills in with guided generation.
///
/// The `@Generable` macro lets the model produce this type directly instead of free-form text, and it also
/// generates a `PartiallyGenerated` version whose properties are optional so a streamed response can be shown
/// while it is still being written.
@available(iOS 26, *)
@Generable
struct RecipeIdea {
    /// The short name of the dish.
    @Guide(description: "A short, appealing name for the dish.")
    let name: String

    /// A one sentence description of the dish.
    @Guide(description: "A one sentence description of the dish.")
    let summary: String

    /// The main ingredients of the dish.
    @Guide(description: "The main ingredients of the dish, without quantities.", .count(4))
    let ingredients: [String]
}
