//
//  ContentMarginGuideReadout.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 12/1/26.
//

import SwiftUI

/// Displays the insets the container content margin guide resolves to at its position.
///
/// This uses `GeometryProxy.contentMargins(for:edges:)` to read the guide's value
/// instead of applying it as an inset.
@available(iOS 27.1, *)
struct ContentMarginGuideReadout: View {
    var body: some View {
        GeometryReader { proxy in
            let insets = proxy.contentMargins(for: .container)

            VStack(alignment: .leading) {
                Text("Container guide insets")
                    .font(.headline)

                Text("top \(insets.top, format: .number.precision(.fractionLength(1)))")
                Text("leading \(insets.leading, format: .number.precision(.fractionLength(1)))")
                Text("bottom \(insets.bottom, format: .number.precision(.fractionLength(1)))")
                Text("trailing \(insets.trailing, format: .number.precision(.fractionLength(1)))")
            }
            .font(.footnote.monospacedDigit())
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .frame(height: 110)
    }
}

#Preview {
    if #available(iOS 27.1, *) {
        ContentMarginGuideReadout()
            .padding()
    }
}
