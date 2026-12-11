//
//  SceneStorageExample.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows how to use `SceneStorage` to restore per-scene view state.
///
/// `SceneStorage` works like `@State`, but the value is also saved by the system and restored
/// the next time the scene is created, such as after the app is terminated in the background.
///
/// 1. Declare the property with `@SceneStorage("key")` and a default value.
/// 2. Use it like any other state, including creating bindings with `$`.
///
/// - Remark: Each scene has its own copy of the values. On iPad and macOS, two windows have independent state.
/// - Remark: Supported types are `Bool`, `Int`, `Double`, `String`, `URL`, `Data`, and `String` or `Int`
///   backed `RawRepresentable` types. Do not store sensitive or large data.
/// - Important: `SceneStorage` is not `AppStorage`. `SceneStorage` holds per-scene UI state, such as a draft or
///   selected tab, that the system restores with that scene. It is cleared when the scene is closed or the app is
///   force-quit. `AppStorage` is backed by `UserDefaults`, is shared by every scene in the app, and persists until
///   removed, which makes it the right choice for settings and preferences.
/// - Experiment: Change the values, then stop and relaunch the app (without a force quit from the app switcher)
///   to see them restored.
struct SceneStorageExample: View {
    /// The text typed by the user, restored with the scene.
    @SceneStorage("SceneStorageExample.draft")
    private var draft = ""

    /// The counter value, restored with the scene.
    @SceneStorage("SceneStorageExample.count")
    private var count = 0

    /// The selected favorite, restored with the scene.
    @SceneStorage("SceneStorageExample.favorite")
    private var favorite = SceneStorageFavorite.red

    var body: some View {
        Form {
            Section("Text") {
                TextField("Draft", text: $draft)
            }

            Section("Counter") {
                Stepper("Count: \(count)", value: $count)
            }

            Section("Enum") {
                Picker("Favorite", selection: $favorite) {
                    ForEach(SceneStorageFavorite.allCases) { option in
                        Text(option.name)
                            .tag(option)
                    }
                }
                .pickerStyle(.segmented)

                Rectangle()
                    .fill(favorite.color)
                    .frame(height: 44)
            }
        }
    }
}

#Preview {
    SceneStorageExample()
}
