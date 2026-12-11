//
//  ViewSortOrderMenu.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 12/11/26.
//

import SwiftUI

/// A menu for choosing how the list of views is sorted.
struct ViewSortOrderMenu: View {
    /// The currently selected sort order.
    @Binding var sortOrder: ViewSortOrder

    var body: some View {
        Menu("Sort", systemImage: "arrow.up.arrow.down") {
            EnumPicker(title: "Sort By", capitalized: true, selection: $sortOrder)
                .pickerStyle(.inline)
        }
    }
}

#Preview {
    @Previewable @State var sortOrder = ViewSortOrder.version

    NavigationStack {
        Text("Sort order: \(sortOrder.rawValue)")
            .toolbar {
                ViewSortOrderMenu(sortOrder: $sortOrder)
            }
    }
}
