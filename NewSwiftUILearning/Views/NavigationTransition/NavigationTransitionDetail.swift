//
//  NavigationTransitionDetail.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 11/25/26.
//

import SwiftUI

/// A simple colored destination used to demonstrate navigation transitions.
struct NavigationTransitionDetail: View {
    /// The title shown in the middle of the destination.
    let title: String

    /// The background color of the destination.
    let color: Color

    var body: some View {
        Text(title)
            .font(.largeTitle)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(color.opacity(0.3))
    }
}

#Preview {
    NavigationTransitionDetail(title: "Zoom", color: .green)
}
