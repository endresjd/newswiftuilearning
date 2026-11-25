//
//  ScrollingWithAnchorExample.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/24/26.
//

import SwiftUI

/// Shows how to scroll programmatically with `ScrollPosition` and an anchor (iOS 18).
///
/// `ScrollPosition` is a value stored in `@State` and bound to a scroll view with `scrollPosition(_:anchor:)`.
/// Calling `scrollTo(id:anchor:)` on it scrolls the view with that identifier into place, and the anchor decides
/// which part of the scroll view the target lines up with: `.top` puts it at the top edge, `.center` in the middle,
/// and `.bottom` at the bottom edge. `scrollTo(edge:)` jumps to an edge, and `viewID(type:)` reports the
/// identifier of the view that is currently at the position.
///
/// This replaces the older `ScrollViewReader` and `ScrollViewProxy` approach, because the position is plain state
/// that any code in the view can read or change without a proxy.
///
/// - SeeAlso: [Modern SwiftUI APIs for programmatic scrolling](https://nilcoalescing.com/blog/ModernSwiftUIAPIsForProgrammaticScrolling)
struct ScrollingWithAnchorExample: View {
    /// The anchors that can be used when scrolling to a row.
    enum AnchorChoice: String, CaseIterable {
        /// Lines the row up with the top edge of the scroll view.
        case top = "Top"

        /// Lines the row up with the center of the scroll view.
        case center = "Center"

        /// Lines the row up with the bottom edge of the scroll view.
        case bottom = "Bottom"

        /// The `UnitPoint` matching this choice.
        var unitPoint: UnitPoint {
            switch self {
            case .top:
                .top
            case .center:
                .center
            case .bottom:
                .bottom
            }
        }
    }

    /// The number of rows in the scroll view.
    let rowCount = 100

    /// The position of the scroll view, which is changed to scroll it.
    @State private var position = ScrollPosition(idType: Int.self)

    /// The anchor used when scrolling to the target row.
    @State private var anchorChoice = AnchorChoice.center

    /// The row that the "Scroll to Row" button scrolls to.
    @State private var targetRow = 50

    var body: some View {
        VStack {
            ScrollView {
                LazyVStack {
                    ForEach(0..<rowCount, id: \.self) { row in
                        Text("Row \(row)")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(row == targetRow ? Color.accentColor.opacity(0.4) : Color.gray.opacity(0.15))
                            .clipShape(.rect(cornerRadius: 8))
                    }
                }
                .scrollTargetLayout()
                .padding(.horizontal)
            }
            // The binding connects this scroll view to the position state. The anchor given here
            // is the default used when the position is set with only an identifier.
            .scrollPosition($position, anchor: .center)

            Form {
                // viewID reports the identifier of the view currently at the position, which
                // stays nil until the position has been set or the scroll view has been scrolled.
                LabeledContent("Position", value: position.viewID(type: Int.self).map { "Row \($0)" } ?? "None")

                Stepper("Target row: \(targetRow)", value: $targetRow, in: 0...(rowCount - 1))

                Picker("Anchor", selection: $anchorChoice) {
                    ForEach(AnchorChoice.allCases, id: \.self) { choice in
                        Text(choice.rawValue)
                    }
                }
                .pickerStyle(.segmented)

                // The anchor passed to scrollTo(id:anchor:) overrides the one given to
                // scrollPosition.
                Button("Scroll to Row") {
                    withAnimation {
                        position.scrollTo(id: targetRow, anchor: anchorChoice.unitPoint)
                    }
                }

                HStack {
                    Button("Top") {
                        withAnimation {
                            position.scrollTo(edge: .top)
                        }
                    }

                    Spacer()

                    Button("Bottom") {
                        withAnimation {
                            position.scrollTo(edge: .bottom)
                        }
                    }
                }
                .buttonStyle(.borderless)
            }
            .frame(maxHeight: 300)
        }
    }
}

#Preview {
    ScrollingWithAnchorExample()
}
