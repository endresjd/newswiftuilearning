//
//  ToolBarExample.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/24/26.
//

import SwiftUI

/// A view demonstrating toolbar item placement, overflow behavior, and toolbar minimization.
///
/// The view shows a scrolling list of numbers inside a `NavigationStack` with:
/// - A primary action that stays visible, using `.visibilityPriority(.high)` so it is
///   the last item to move into the overflow menu.
/// - A group of secondary actions that are placed in the overflow menu.
/// - A navigation bar that minimizes when the user scrolls down, via
///   `.toolbarMinimizationBehavior(.onScrollDown, for: .navigationBar)`.
///
/// - SeeAlso: [Taking control of toolbar items in SwiftUI](https://swiftwithmajid.com/2026/06/23/taking-control-of-toolbar-items-in-swiftui)
@available(iOS 27.0, *)
struct ToolBarExample: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                ForEach(0..<50) { index in
                    Text("\(index)").padding()
                }

                Text("Hello, World!")
                    .frame(maxWidth: .infinity)
            }
            .navigationTitle("Hello")
            .toolbar {
                // I believe this one will always show.  Its placement can be adjusted
                // with things like .topBarPinnedTrailing which will put it after
                // the overflow menu on iOS.
                ToolbarItemGroup(placement: .primaryAction) {
                    Button("Action 1") {
                    }
                }
                // When toolbar space is limited, items with a lower priority move
                // into the overflow menu before items with a higher priority.
                .visibilityPriority(.high)

                // These seem to all go into the overflow menu
                ToolbarItemGroup(placement: .secondaryAction) {
                    Button("Action 2") {
                    }

                    Button("Action 3") {
                    }

                    Button("Action 4") {
                    }

                    Button("Action 5") {
                    }
                }
            }
        }
        // Adjust how the title changes.  This one makes it go away.
        .toolbarMinimizationBehavior(.onScrollDown, for: .navigationBar)
    }
}

@available(iOS 27.0, *)
#Preview {
    NavigationStack {
        ToolBarExample()
    }
}
