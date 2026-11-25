//
//  SwipeActionsContainerExample.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 11/25/26.
//

import SwiftUI

/// Shows how to use `swipeActionsContainer()` to get `List`-style swipe actions in a `ScrollView`.
///
/// A `List` coordinates its rows' swipe actions automatically.  Rows in a `ScrollView` and
/// `LazyVStack` do not, so `swipeActionsContainer()` is applied to the scroll view to ensure:
/// 1. Only one row's swipe actions are revealed at a time.
/// 2. Scrolling dismisses any open actions.
/// 3. Tapping outside the active row dismisses its actions.
///
/// - Remark: Applying `swipeActionsContainer()` to a `List` is a no-op.
/// - Experiment: Remove `swipeActionsContainer()` and swipe several rows to see them all stay open.
/// - Requires: iOS 27
/// - SeeAlso: [Swipe actions outside of List in SwiftUI](https://swiftwithmajid.com/2026/06/16/swipe-actions-outside-of-list-in-swiftui)
@available(iOS 27, *)
struct SwipeActionsContainerExample: View {
    /// The names displayed in the rows.
    @State private var names = [
        "Apple",
        "Banana",
        "Cherry",
        "Grape",
        "Lemon",
        "Mango",
        "Orange",
        "Peach",
    ]

    /// The names of the rows that are pinned.
    @State private var pinned = Set<String>()

    var body: some View {
        ScrollView {
            LazyVStack {
                ForEach(names, id: \.self) { name in
                    SwipeActionsContainerRow(
                        name: name,
                        pinned: pinned.contains(name),
                        onPin: {
                            if pinned.contains(name) {
                                pinned.remove(name)
                            } else {
                                pinned.insert(name)
                            }
                        },
                        onDelete: {
                            withAnimation {
                                names.removeAll { existing in
                                    existing == name
                                }
                            }
                        }
                    )
                }
            }
            .padding(.horizontal)
        }
        .swipeActionsContainer()
        .navigationTitle("Swipe Actions Container")
    }
}

@available(iOS 27, *)
#Preview {
    NavigationStack {
        SwipeActionsContainerExample()
    }
}
