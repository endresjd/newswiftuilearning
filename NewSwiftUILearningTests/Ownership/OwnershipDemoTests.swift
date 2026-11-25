//
//  OwnershipDemoTests.swift
//  NewSwiftUILearningTests
//
//  Created by Endres, John on 11/25/26.
//

import Testing

@testable import NewSwiftUILearning

@Suite("Ownership Demo Tests")
struct OwnershipDemoTests {
    @Test("UniqueBox changes in place and moves to a new owner")
    @MainActor
    @available(iOS 27, *)
    func uniqueBoxLines() {
        let lines = OwnershipDemo.uniqueBoxLines()

        #expect(lines.count == 4)
        #expect(lines[0] == "Created box with 10 points")
        #expect(lines[1] == "Changed in place to 15 points")
        #expect(lines[3] == "The new owner read 15 points and released the box")
    }

    @Test("Ref reads the same value from several references")
    @MainActor
    @available(iOS 27, *)
    func refLines() {
        let lines = OwnershipDemo.refLines()

        #expect(lines.count == 3)
        #expect(lines[1] == "Grace has 20 points")
        #expect(lines[2] == "Grace has 20 points")
    }

    @Test("MutableRef changes the original value")
    @MainActor
    @available(iOS 27, *)
    func mutableRefLines() {
        let lines = OwnershipDemo.mutableRefLines()

        #expect(lines.count == 2)
        #expect(lines[0] == "Changed through the MutableRef to 37 points")
        #expect(lines[1] == "The original now has 37 points")
    }
}
