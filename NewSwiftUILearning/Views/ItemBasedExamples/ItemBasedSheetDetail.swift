//
//  ItemBasedSheetDetail.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/24/26.
//

import SwiftUI

/// The content of the sheet presented by ``ItemBasedSheetExample``.
@available(iOS 26.0, *)
struct ItemBasedSheetDetail: View {
    /// The contact to show.
    let contact: ItemBasedSheetExample.Contact

    /// The action that dismisses the sheet.
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                LabeledContent("Name", value: contact.name)
                LabeledContent("Role", value: contact.role)
                LabeledContent("Email", value: contact.email)
            }
            .navigationTitle(contact.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(role: .close) {
                        dismiss()
                    }
                }
            }
        }
    }
}

@available(iOS 26.0, *)
#Preview {
    ItemBasedSheetDetail(
        contact: ItemBasedSheetExample.Contact(
            name: "Ada Lovelace",
            role: "Mathematician",
            email: "ada@example.com"
        )
    )
}
