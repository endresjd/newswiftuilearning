//
//  SceneStorageFavorite.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// A favorite color choice that can be stored in `SceneStorage`.
///
/// `SceneStorage` supports `String`-backed `RawRepresentable` types, so this enum can be persisted directly.
enum SceneStorageFavorite: String, CaseIterable, Identifiable {
    case red
    case green
    case blue

    /// The identifier used by `ForEach`.
    var id: String {
        rawValue
    }

    /// The display name of the choice.
    var name: String {
        rawValue.capitalized
    }

    /// The color represented by the choice.
    var color: Color {
        switch self {
        case .red:
            .red
        case .green:
            .green
        case .blue:
            .blue
        }
    }
}
