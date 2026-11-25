//
//  ProminentTabExample.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 11/25/26.
//

import SwiftUI

/// Shows how to give one tab prominent visual treatment with `Tab(role: .prominent)`.
///
/// Only one tab can receive the prominent treatment.  When no tab has an explicit `.prominent`
/// role, a tab with the `.search` role may receive the treatment by default.
///
/// - Remark: The prominent tab is the last one declared, which is where the system presents it.
/// - Experiment: Move `role: .prominent` to a different tab or remove it to compare.
/// - Requires: iOS 27
/// - SeeAlso: [SwiftUI's New .prominent Tab in iOS 27 Is Not a Floating Action Button](https://www.sagarunagar.com/blog/swiftui-prominent-tab-is-not-a-floating-action-button/?utm_source=substack&utm_medium=email)
@available(iOS 27, *)
struct ProminentTabExample: View {
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                Text("Home")
            }

            Tab("Library", systemImage: "books.vertical") {
                Text("Library")
            }

            Tab("Compose", systemImage: "square.and.pencil", role: .prominent) {
                Text("Compose")
            }
        }
    }
}

@available(iOS 27, *)
#Preview {
    ProminentTabExample()
}
