//
//  ItemBasedAlertExample.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/24/26.
//

import SwiftUI

/// Shows how to present an alert from an optional item with the `alert(_:item:actions:message:)` modifier.
///
/// The usual way to show an alert about a specific value needs a `Bool` binding for `isPresented` plus a separate
/// optional property that holds the value, and the two have to be kept in sync. The item-based alert takes a
/// binding to an optional value instead. The alert is presented when the value is non-nil, the value is passed to
/// the `actions` and `message` closures, and the system sets the binding back to `nil` when the alert
/// is dismissed.
struct ItemBasedAlertExample: View {
    /// A document that can be deleted from the list.
    struct Document: Identifiable {
        /// The unique identifier of the document.
        let id = UUID()

        /// The name of the document.
        let name: String

        /// The size of the document in kilobytes.
        let size: Int
    }

    /// The documents shown in the list.
    @State private var documents = [
        Document(name: "Budget.xlsx", size: 240),
        Document(name: "Resume.pdf", size: 96),
        Document(name: "Vacation.key", size: 5120),
    ]

    /// The document waiting for delete confirmation.
    ///
    /// The alert is shown while this is non-nil.
    @State private var documentToDelete: Document?

    var body: some View {
        List {
            Text("Swipe left on other rows")

            ForEach(documents) { document in
                LabeledContent(document.name, value: "\(document.size) KB")
                    .swipeActions {
                        Button("Delete", role: .destructive) {
                            documentToDelete = document
                        }
                    }
            }
        }
        // There is no isPresented binding. Setting documentToDelete shows the alert,
        // and the system clears it when any action is tapped.
        .alert("Delete Document?", item: $documentToDelete) { document in
            Button("Delete", role: .destructive) {
                documents.removeAll { existing in
                    existing.id == document.id
                }
            }

            Button("Cancel", role: .cancel) {
            }
        } message: { document in
            Text("\(document.name) (\(document.size) KB) will be permanently deleted.")
        }
    }
}

#Preview {
    ItemBasedAlertExample()
}
