//
//  ContentMarginGuideBlock.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 12/1/26.
//

import SwiftUI

/// A colored block that fills the width it is proposed and shows a title.
struct ContentMarginGuideBlock: View {
    /// The text displayed in the block.
    let title: String

    /// The fill color of the block.
    let color: Color

    var body: some View {
        Text(title)
            .font(.footnote.monospaced())
            .frame(maxWidth: .infinity)
            .padding(.vertical, 24)
            .background(color.opacity(0.3), in: RoundedRectangle(cornerRadius: 8))
    }
}

#Preview {
    ContentMarginGuideBlock(title: "Without the guide", color: .blue)
        .padding()
}
