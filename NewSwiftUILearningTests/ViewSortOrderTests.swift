//
//  ViewSortOrderTests.swift
//  NewSwiftUILearningTests
//
//  Created by John Endres on 12/11/26.
//

import Testing

@testable import NewSwiftUILearning

@Suite("View Sort Order Tests")
struct ViewSortOrderTests {
    @Test("Version order lists newest version first then alphabetical")
    @MainActor
    func versionOrder() {
        let routers: [ViewRouter] = [.angularGradient, .asyncImage, .arrangementView, .alert]

        let result = ViewSortOrder.version.sorted(routers)

        #expect(result == [.arrangementView, .alert, .asyncImage, .angularGradient])
    }

    @Test("Alphabetical order ignores version")
    @MainActor
    func alphabeticalOrder() {
        let routers: [ViewRouter] = [.asyncImage, .arrangementView, .angularGradient, .alert]

        let result = ViewSortOrder.alphabetical.sorted(routers)

        #expect(result == [.alert, .angularGradient, .arrangementView, .asyncImage])
    }

    @Test("Alphabetical order ignores case")
    @MainActor
    func alphabeticalIgnoresCase() {
        let routers: [ViewRouter] = [.asyncImage, .appearsActive, .alert]

        let result = ViewSortOrder.alphabetical.sorted(routers)

        #expect(result == [.alert, .appearsActive, .asyncImage])
    }

    @Test("Sorting an empty list returns an empty list")
    @MainActor
    func emptyList() {
        let result = ViewSortOrder.alphabetical.sorted([])

        #expect(result.isEmpty)
    }
}
