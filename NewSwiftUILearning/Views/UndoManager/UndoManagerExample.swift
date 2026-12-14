//
//  UndoManagerExample.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/14/26.
//

import SwiftUI

/// Shows how to support undo and redo with the `UndoManager` from the SwiftUI environment.
///
/// 1. Read the manager with `@Environment(\.undoManager)`.
/// 2. Before or after each edit, call `registerUndo(withTarget:handler:)` with a closure that reverses the edit.
/// 3. Call `setActionName(_:)` so the menu titles read "Undo Add Item".
///
/// - Remark: The environment value is `nil` when the scene has no undo manager. The system provides one for
///   windows, and it is what shake to undo, the iPad keyboard shortcuts, and the Mac Edit menu talk to.
/// - Remark: Registering an undo from inside an undo handler records a redo, so no separate redo code is needed.
/// - Important: `UndoManager` is not observable. The view listens for its notifications to keep the button
///   state current.
/// - Experiment: Add and delete items, then undo with the toolbar, Command-Z, or by shaking the device.
///
/// - SeeAlso: [Supporting undo and redo in SwiftUI](https://tanaschita.com/swiftui-undo-redo)
struct UndoManagerExample: View {
    /// The undo manager provided by the environment.
    @Environment(\.undoManager) private var undoManager

    /// The list being edited.
    @State private var model = UndoManagerExampleModel()

    /// Whether there is an action to undo.
    @State private var undoable = false

    /// Whether there is an action to redo.
    @State private var redoable = false

    /// The title for the undo button, such as "Undo Add Item".
    @State private var undoTitle = "Undo"

    /// The title for the redo button, such as "Redo Add Item".
    @State private var redoTitle = "Redo"

    var body: some View {
        List {
            ForEach(model.items, id: \.self) { item in
                Text(item)
            }
            .onDelete { offsets in
                model.delete(at: offsets, undoManager: undoManager)
            }
        }
        .navigationTitle("UndoManager")
        .toolbar {
            ToolbarItemGroup {
                Button(undoTitle, systemImage: "arrow.uturn.backward") {
                    undoManager?.undo()
                }
                .disabled(!undoable)

                Button(redoTitle, systemImage: "arrow.uturn.forward") {
                    undoManager?.redo()
                }
                .disabled(!redoable)

                Button("Add", systemImage: "plus") {
                    model.add(undoManager: undoManager)
                }
            }
        }
        .task {
            refresh()

            for await _ in NotificationCenter.default.notifications(named: .NSUndoManagerDidCloseUndoGroup) {
                refresh()
            }
        }
        .task {
            for await _ in NotificationCenter.default.notifications(named: .NSUndoManagerDidUndoChange) {
                refresh()
            }
        }
        .task {
            for await _ in NotificationCenter.default.notifications(named: .NSUndoManagerDidRedoChange) {
                refresh()
            }
        }
    }

    /// Refreshes the button state from the undo manager.
    func refresh() {
        undoable = undoManager?.canUndo ?? false
        redoable = undoManager?.canRedo ?? false
        undoTitle = undoManager?.undoMenuItemTitle ?? "Undo"
        redoTitle = undoManager?.redoMenuItemTitle ?? "Redo"
    }
}

#Preview {
    NavigationStack {
        UndoManagerExample()
    }
}
