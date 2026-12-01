//
//  ContentMarginGuideBadge.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 12/1/26.
//

import SwiftUI

/// A small badge that is positioned within the container content margins using an alignment.
///
/// The badge does not fill the size it is proposed, so the `alignment` passed to
/// `contentMargins(for:edges:alignment:)` decides where it sits within the inset bounds.
@available(iOS 27.1, *)
struct ContentMarginGuideBadge: View {
    /// The edges inset by the container guide.
    let edges: Edge.Set

    /// Where the badge sits within the inset bounds.
    let alignment: Alignment

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(.gray.opacity(0.2))

            Text("Badge")
                .font(.footnote.bold())
                .padding(8)
                .background(.orange, in: Capsule())
                .contentMargins(for: .container, edges: edges, alignment: alignment)
        }
        .frame(height: 140)
    }
}

#Preview {
    if #available(iOS 27.1, *) {
        ContentMarginGuideBadge(edges: .all, alignment: .bottomTrailing)
            .padding()
    }
}
