//
//  AppearsActiveExample.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows how to use the `appearsActive` environment value to adapt a view to the window's active state.
///
/// On macOS, views in the focused (key) window should appear active. When the window loses focus,
/// `appearsActive` becomes `false` and views should tone down their appearance, such as replacing
/// the accent color with a desaturated style.
///
/// 1. Read the value with `@Environment(\.appearsActive)`.
/// 2. Use it to choose styles, colors, or content.
///
/// - Remark: On all platforms other than macOS, `appearsActive` is always `true`.
/// - Experiment: Run on macOS and click on another window to watch the card below change.
struct AppearsActiveExample: View {
    var body: some View {
        VStack(spacing: 20) {
            AppearsActiveCard()

            Text("Click outside of this window on macOS to make it inactive.")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
    }
}

#Preview("Active") {
    AppearsActiveExample()
}

#Preview("Inactive") {
    AppearsActiveExample()
        .environment(\.appearsActive, false)
}
