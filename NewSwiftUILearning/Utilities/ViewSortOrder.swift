//
//  ViewSortOrder.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 12/11/26.
//

import Foundation

/// The order in which the router views are listed.
enum ViewSortOrder: String, CaseIterable {
    /// Newest OS version first, then alphabetical by name within a version.
    case version

    /// Alphabetical by name, ignoring case.
    case alphabetical

    /// Sorts the given routers using this sort order.
    ///
    /// Names are compared with `localizedStandardCompare`, which ignores case and diacritics.
    ///
    /// - Parameter routers: The routers to sort.
    /// - Returns: The routers sorted according to this sort order.
    func sorted(_ routers: [ViewRouter]) -> [ViewRouter] {
        routers.sorted { lhs, rhs in
            if self == .version, lhs.version != rhs.version {
                return lhs.version > rhs.version
            }

            return lhs.name.localizedStandardCompare(rhs.name) == .orderedAscending
        }
    }
}
