//
//  OutlineBuilderTests.swift
//  NewSwiftUILearningTests
//
//  Created by Endres, John on 11/25/26.
//

import Testing

@testable import NewSwiftUILearning

@Suite("Outline Builder Tests")
struct OutlineBuilderTests {
    @Test("Strings become lines in order")
    @MainActor
    func stringsBecomeLines() {
        let outline = Outline {
            "first"
            "second"
        }

        #expect(outline.lines == ["first", "second"])
    }

    @Test("Integers become numbered lines")
    @MainActor
    func integersBecomeNumberedLines() {
        let outline = Outline {
            7
        }

        #expect(outline.lines == ["#7"])
    }

    @Test("An if statement includes its body when true")
    @MainActor
    func ifIncludesBody() {
        let included = true

        let outline = Outline {
            "start"

            if included {
                "optional"
            }
        }

        #expect(outline.lines == ["start", "optional"])
    }

    @Test("An if statement omits its body when false")
    @MainActor
    func ifOmitsBody() {
        let included = false

        let outline = Outline {
            "start"

            if included {
                "optional"
            }
        }

        #expect(outline.lines == ["start"])
    }

    @Test("An if/else statement chooses the matching branch")
    @MainActor
    func ifElseChoosesBranch() {
        let first = Outline {
            if true {
                "yes"
            } else {
                "no"
            }
        }

        let second = Outline {
            if false {
                "yes"
            } else {
                "no"
            }
        }

        #expect(first.lines == ["yes"])
        #expect(second.lines == ["no"])
    }

    @Test("A for loop combines every iteration")
    @MainActor
    func forLoopCombinesIterations() {
        let outline = Outline {
            for number in 1...3 {
                number
            }
        }

        #expect(outline.lines == ["#1", "#2", "#3"])
    }

    @Test("A nested outline is indented one level")
    @MainActor
    func nestedOutlineIsIndented() {
        let outline = Outline {
            "parent"

            Outline {
                "child"
            }
        }

        #expect(outline.lines == ["parent", "    child"])
    }
}
