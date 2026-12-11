//
//  AppearsActiveCard.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// A card that changes its icon, text, and background based on the `appearsActive` environment value.
struct AppearsActiveCard: View {
    /// Whether the window containing this view should currently appear active.
    @Environment(\.appearsActive) private var appearsActive

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: appearsActive ? "checkmark.circle.fill" : "moon.zzz.fill")
                .font(.system(size: 48))

            Text(appearsActive ? "Active" : "Inactive")
                .font(.title)
                .bold()

            Text("appearsActive = \(appearsActive.description)")
                .font(.caption)
                .monospaced()
        }
        .foregroundStyle(appearsActive ? Color.white : Color.secondary)
        .frame(maxWidth: .infinity)
        .padding(24)
        .background(appearsActive ? Color.accentColor : Color.gray.opacity(0.2), in: .rect(cornerRadius: 16))
    }
}

#Preview("Active") {
    AppearsActiveCard()
        .padding()
}

#Preview("Inactive") {
    AppearsActiveCard()
        .environment(\.appearsActive, false)
        .padding()
}
