//
//  SwipeActionsContainerRow.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 11/25/26.
//

import SwiftUI

/// A custom row with swipe actions, used in a `ScrollView` rather than a `List`.
///
/// The row dims while its swipe actions are revealed by using the
/// `onPresentationChanged` variant of `swipeActions`.
@available(iOS 27, *)
struct SwipeActionsContainerRow: View {
    /// The name displayed in the row.
    let name: String

    /// Whether the row is currently pinned.
    let pinned: Bool

    /// The action performed when the pin button is tapped.
    let onPin: () -> Void

    /// The action performed when the delete button is tapped.
    let onDelete: () -> Void

    /// Whether the swipe actions are currently revealed.
    @State private var swiped = false

    var body: some View {
        HStack {
            Text(name)

            Spacer()

            if pinned {
                Image(systemName: "pin.fill")
                    .foregroundStyle(.orange)
            }
        }
        .padding()
        .background(.background.secondary)
        .opacity(swiped ? 0.5 : 1.0)
        .swipeActions(edge: .leading) {
            Button {
                onPin()
            } label: {
                Label(pinned ? "Unpin" : "Pin", systemImage: pinned ? "pin.slash" : "pin")
            }
            .tint(.orange)
        }
        .swipeActions(edge: .trailing) {
            Button(role: .destructive) {
                onDelete()
            } label: {
                Label("Delete", systemImage: "trash")
            }
        } onPresentationChanged: { presented in
            swiped = presented
        }
    }
}

@available(iOS 27, *)
#Preview {
    SwipeActionsContainerRow(
        name: "Apple",
        pinned: true,
        onPin: {
        },
        onDelete: {
        }
    )
}
