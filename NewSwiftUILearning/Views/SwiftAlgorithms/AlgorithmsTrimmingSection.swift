//
//  AlgorithmsTrimmingSection.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows `trimming(while:)` and `rotate(toStartAt:)`.
struct AlgorithmsTrimmingSection: View {
    /// The text that is trimmed.
    @State private var text = "   hello world   "

    /// The index of the element that becomes first after rotating.
    @State private var offset = 2

    /// The numbers that are rotated.
    private let numbers = [1, 2, 3, 4, 5]

    var body: some View {
        Section("Trimming and Rotating") {
            TextField("Text", text: $text)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

            LabeledContent("trimming(while: isWhitespace)", value: "\"\(AlgorithmsDemo.trimmed(text))\"")

            Stepper("Start at: \(offset)", value: $offset, in: 0...4)

            AlgorithmsRows(title: "rotate(toStartAt: \(offset)) of \(numbers)", rows: [AlgorithmsDemo.rotated(numbers, toStartAt: offset).description])
        }
    }
}

#Preview {
    Form {
        AlgorithmsTrimmingSection()
    }
}
