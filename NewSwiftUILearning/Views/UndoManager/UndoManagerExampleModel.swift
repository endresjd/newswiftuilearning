//
//  UndoManagerExampleModel.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/14/26.
//

import Foundation

/// A shopping list whose edits register their inverse operation with an `UndoManager`.
///
/// `UndoManager` stores closures that reverse an edit. When an undo runs, any undo registration made by
/// that closure is automatically recorded as a redo. Pairing `insert` and `remove` so that each registers the
/// other is all that is needed to support both undo and redo.
@Observable
final class UndoManagerExampleModel {
    /// The items currently in the list.
    var items = ["Apples", "Bread", "Cheese"]

    /// The number used to name the next added item.
    var nextNumber = 1

    /// Appends a new item to the end of the list and registers the edit for undo.
    ///
    /// - Parameter undoManager: The undo manager that records the edit, or `nil` to skip undo support.
    func add(undoManager: UndoManager?) {
        let name = "Item \(nextNumber)"

        nextNumber += 1

        insert(name, at: items.count, actionName: "Add Item", undoManager: undoManager)
    }

    /// Deletes the items at the given offsets and registers each removal for undo.
    ///
    /// - Parameters:
    ///   - offsets: The offsets of the items to remove.
    ///   - undoManager: The undo manager that records the edit, or `nil` to skip undo support.
    func delete(at offsets: IndexSet, undoManager: UndoManager?) {
        // Remove from the end so earlier offsets stay valid.
        for index in offsets.sorted().reversed() {
            remove(at: index, actionName: "Delete Item", undoManager: undoManager)
        }
    }

    /// Inserts an item and registers a removal as its undo action.
    ///
    /// - Parameters:
    ///   - name: The item to insert.
    ///   - index: The position at which to insert the item.
    ///   - actionName: The name shown in the Undo and Redo menu titles.
    ///   - undoManager: The undo manager that records the edit, or `nil` to skip undo support.
    func insert(_ name: String, at index: Int, actionName: String, undoManager: UndoManager?) {
        items.insert(name, at: index)

        undoManager?
            .registerUndo(withTarget: self) { model in
                model.remove(at: index, actionName: actionName, undoManager: undoManager)
            }

        undoManager?.setActionName(actionName)
    }

    /// Removes an item and registers a re-insertion as its undo action.
    ///
    /// - Parameters:
    ///   - index: The position of the item to remove.
    ///   - actionName: The name shown in the Undo and Redo menu titles.
    ///   - undoManager: The undo manager that records the edit, or `nil` to skip undo support.
    func remove(at index: Int, actionName: String, undoManager: UndoManager?) {
        let name = items.remove(at: index)

        undoManager?
            .registerUndo(withTarget: self) { model in
                model.insert(name, at: index, actionName: actionName, undoManager: undoManager)
            }

        undoManager?.setActionName(actionName)
    }
}
