//
//  ItemBasedSheetExample.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/24/26.
//

import SwiftUI

/// Shows how to present a sheet from an optional item with the `sheet(item:onDismiss:content:)` modifier.
///
/// Presenting a sheet about a specific value with `sheet(isPresented:)` needs a `Bool` binding plus a separate
/// optional property that holds the value, and the two have to be kept in sync. The item-based sheet takes a
/// binding to an optional `Identifiable` value instead. The sheet is presented when the value is non-nil, the
/// value is passed to the `content` closure, and the system sets the binding back to `nil` when the sheet is
/// dismissed.
@available(iOS 26.0, *)
struct ItemBasedSheetExample: View {
    /// A contact that can be shown in a sheet.
    struct Contact: Identifiable {
        /// The unique identifier of the contact.
        let id = UUID()

        /// The name of the contact.
        let name: String

        /// The role of the contact.
        let role: String

        /// The email address of the contact.
        let email: String
    }

    /// The contacts shown in the list.
    @State private var contacts = [
        Contact(name: "Ada Lovelace", role: "Mathematician", email: "ada@example.com"),
        Contact(name: "Grace Hopper", role: "Rear Admiral", email: "grace@example.com"),
        Contact(name: "Alan Turing", role: "Computer Scientist", email: "alan@example.com"),
    ]

    /// The contact whose details are being shown.
    ///
    /// The sheet is shown while this is non-nil.
    @State private var selectedContact: Contact?

    var body: some View {
        List(contacts) { contact in
            Button(contact.name) {
                selectedContact = contact
            }
        }
        // There is no isPresented binding. Setting selectedContact shows the sheet,
        // and the system clears it when the sheet is dismissed.
        .sheet(item: $selectedContact) { contact in
            ItemBasedSheetDetail(contact: contact)
                .presentationDetents([.medium])
        }
    }
}

@available(iOS 26.0, *)
#Preview {
    ItemBasedSheetExample()
}
