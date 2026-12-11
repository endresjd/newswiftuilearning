//
//  AlgorithmsRows.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// A titled list of result lines.
struct AlgorithmsRows: View {
    /// The name of the algorithm call that produced the rows.
    let title: String

    /// The text of each result.
    let rows: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)

            if rows.isEmpty {
                Text("empty")
            } else {
                ForEach(Array(rows.enumerated()), id: \.offset) { row in
                    Text(row.element)
                        .font(.body.monospaced())
                }
            }
        }
    }
}

#Preview {
    Form {
        AlgorithmsRows(title: "chunks(ofCount: 3)", rows: ["[1, 2, 3]", "[4, 5, 6]", "[7]"])
    }
}
