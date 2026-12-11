//
//  AlgorithmsChunkingSection.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows `chunks(ofCount:)`, `evenlyChunked(in:)`, `windows(ofCount:)`, `chunked(by:)`, and `chunked(on:)`.
struct AlgorithmsChunkingSection: View {
    /// The size of each chunk or window.
    @State private var size = 3

    /// The numbers that are split apart.
    private let numbers = Array(1...10)

    /// Numbers that contain several ascending runs.
    private let wavyNumbers = [3, 4, 9, 2, 5, 6, 1, 8]

    /// Words sorted by length so that equal lengths are adjacent.
    private let words = ["to", "be", "cat", "dog", "bird", "fish", "horse"]

    var body: some View {
        Section("Chunking and Windows") {
            Stepper("Size: \(size)", value: $size, in: 1...5)

            let chunksRaw = AlgorithmsDemo.chunks(of: numbers, size: size)

            let chunks = chunksRaw.map { chunk in
                chunk.description
            }

            AlgorithmsRows(title: "chunks(ofCount: \(size))", rows: chunks)

            let evenChunksRaw = AlgorithmsDemo.evenlyChunked(numbers, in: size)

            let evenChunks = evenChunksRaw.map { chunk in
                chunk.description
            }

            AlgorithmsRows(title: "evenlyChunked(in: \(size))", rows: evenChunks)

            let windowsRaw = AlgorithmsDemo.windows(of: numbers, size: size)

            let windows = windowsRaw.map { window in
                window.description
            }

            AlgorithmsRows(title: "windows(ofCount: \(size))", rows: windows)

            let runsRaw = AlgorithmsDemo.ascendingRuns(in: wavyNumbers)

            let runs = runsRaw.map { run in
                run.description
            }

            AlgorithmsRows(title: "chunked(by:) ascending runs of \(wavyNumbers)", rows: runs)

            AlgorithmsRows(title: "chunked(on:) word length", rows: AlgorithmsDemo.groupedByLength(words))
        }
    }
}

#Preview {
    Form {
        AlgorithmsChunkingSection()
    }
}
