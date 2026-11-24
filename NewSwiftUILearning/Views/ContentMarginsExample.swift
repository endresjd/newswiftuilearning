//
//  ContentMarginsExample.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/23/26.
//

import SwiftUI

/// Demonstrates how the `contentMargins` view modifier insets scrollable content.
///
/// Unlike `padding`, `contentMargins` insets the content while still letting it scroll
/// all the way to the edges of the scroll view. The margin can also be applied to the
/// scroll indicators separately from the content.
struct ContentMarginsExample: View {
    /// The edges the margin is applied to.
    enum EdgeChoice: String, CaseIterable, Identifiable {
        /// All four edges.
        case all = "All"

        /// Leading and trailing edges.
        case horizontal = "Horizontal"

        /// Top and bottom edges.
        case vertical = "Vertical"

        /// Only the top edge.
        case top = "Top"

        /// The identifier used by `Picker`.
        var id: String {
            rawValue
        }

        /// The SwiftUI edge set this choice represents.
        var edges: Edge.Set {
            switch self {
            case .all:
                .all
            case .horizontal:
                .horizontal
            case .vertical:
                .vertical
            case .top:
                .top
            }
        }
    }

    /// The part of the scroll view the margin applies to.
    enum PlacementChoice: String, CaseIterable, Identifiable {
        /// Let the system decide, which affects both content and indicators.
        case automatic = "Automatic"

        /// Only the scrolling content.
        case scrollContent = "Scroll Content"

        /// Only the scroll indicators.
        case scrollIndicators = "Scroll Indicators"

        /// The identifier used by `Picker`.
        var id: String {
            rawValue
        }

        /// The SwiftUI placement this choice represents.
        var placement: ContentMarginPlacement {
            switch self {
            case .automatic:
                .automatic
            case .scrollContent:
                .scrollContent
            case .scrollIndicators:
                .scrollIndicators
            }
        }
    }

    /// The length of the margin in points.
    @State private var margin = 40.0

    /// The edges the margin is applied to.
    @State private var edgeChoice = EdgeChoice.all

    /// The part of the scroll view the margin is applied to.
    @State private var placementChoice = PlacementChoice.scrollContent

    var body: some View {
        VStack(spacing: 16) {
            ScrollView {
                VStack(spacing: 8) {
                    ForEach(1...12, id: \.self) { number in
                        Text("Row \(number)")
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 20)
                            .background(Color.blue.opacity(0.3), in: RoundedRectangle(cornerRadius: 8))
                    }
                }
            }
            .scrollIndicatorsFlash(onAppear: true)
            .contentMargins(edgeChoice.edges, margin, for: placementChoice.placement)
            .border(Color.red)

            Text("The red border is the scroll view's frame. Scroll to see that the content still reaches the edges.")
                .font(.footnote)
                .foregroundStyle(.secondary)

            VStack(alignment: .leading) {
                // Sets the length of the margin in points, from 0 to 100. This is the length
                // passed as the second argument to contentMargins. The label shows the
                // current value, and dragging the slider updates the scroll view live.
                LabeledContent("Margin: \(Int(margin)) pt") {
                    Slider(value: $margin, in: 0...100)
                }

                // Chooses which edges of the scroll view receive the margin. All applies it
                // on every side, Horizontal on the leading and trailing sides, Vertical on
                // the top and bottom, and Top on the top edge only. This is the Edge.Set
                // passed as the first argument to contentMargins.
                LabeledContent("Edges") {
                    Picker("Edges", selection: $edgeChoice) {
                        ForEach(EdgeChoice.allCases) { choice in
                            Text(choice.rawValue)
                                .tag(choice)
                        }
                    }
                    .labelsHidden()
                }

                // Chooses which part of the scroll view the margin applies to. Scroll Content
                // insets the rows but lets them scroll to the frame edge, Scroll Indicators
                // moves only the indicators, and Automatic lets the system decide, which
                // normally affects both. This is the ContentMarginPlacement passed to the
                // for: parameter of contentMargins.
                LabeledContent("Placement") {
                    Picker("Placement", selection: $placementChoice) {
                        ForEach(PlacementChoice.allCases) { choice in
                            Text(choice.rawValue)
                                .tag(choice)
                        }
                    }
                    .labelsHidden()
                }
            }
        }
        .padding()
    }
}

#Preview {
    ContentMarginsExample()
}
