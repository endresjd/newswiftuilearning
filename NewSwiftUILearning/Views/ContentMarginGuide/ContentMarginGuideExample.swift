//
//  ContentMarginGuideExample.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 12/1/26.
//

import SwiftUI

/// Demonstrates the `contentMargins(for:edges:alignment:)` view modifier.
///
/// Unlike `contentMargins(_:_:for:)`, which sets a margin on a scrollable view, this
/// modifier insets a view by the value of a `ContentMarginGuide`. The `.container` guide
/// resolves to the margins of the container the view appears in, so a view can lay itself
/// out against the same metric as the content around it.
///
/// - SeeAlso: [How to use layoutMarginsGuide in SwiftUI](https://sarunw.com/posts/swiftui-content-margin-guide)
@available(iOS 27.1, *)
struct ContentMarginGuideExample: View {
    /// The edges the guide insets.
    enum EdgeChoice: String, CaseIterable, Identifiable {
        /// All four edges.
        case all = "All"

        /// Leading and trailing edges.
        case horizontal = "Horizontal"

        /// Top and bottom edges.
        case vertical = "Vertical"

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
            }
        }
    }

    /// Where a view that does not fill its proposal sits within the inset bounds.
    enum AlignmentChoice: String, CaseIterable, Identifiable {
        /// The top leading corner.
        case topLeading = "Top Leading"

        /// The center.
        case center = "Center"

        /// The bottom trailing corner.
        case bottomTrailing = "Bottom Trailing"

        /// The identifier used by `Picker`.
        var id: String {
            rawValue
        }

        /// The SwiftUI alignment this choice represents.
        var alignment: Alignment {
            switch self {
            case .topLeading:
                .topLeading
            case .center:
                .center
            case .bottomTrailing:
                .bottomTrailing
            }
        }
    }

    /// The edges the guide insets.
    @State private var edgeChoice = EdgeChoice.horizontal

    /// Where the badge sits within the inset bounds.
    @State private var alignmentChoice = AlignmentChoice.bottomTrailing

    var body: some View {
        VStack(spacing: 16) {
            VStack(spacing: 16) {
                ContentMarginGuideBlock(title: "Without the guide", color: .blue)

                ContentMarginGuideBlock(title: ".contentMargins(for: .container)", color: .green)
                    .contentMargins(for: .container, edges: edgeChoice.edges)

                ContentMarginGuideBadge(edges: edgeChoice.edges, alignment: alignmentChoice.alignment)

                ContentMarginGuideReadout()
            }
            .border(Color.red)

            Text("The container guide resolves to the margins of the container the view appears in. Those margins can be zero, for example at compact widths, in which case the modifier has no visible effect.")
                .font(.footnote)
                .foregroundStyle(.secondary)

            VStack(alignment: .leading) {
                // Chooses which edges the guide insets. Edges that are not selected are left
                // unchanged, even when the guide provides a value for them.
                LabeledContent("Edges") {
                    Picker("Edges", selection: $edgeChoice) {
                        ForEach(EdgeChoice.allCases) { choice in
                            Text(choice.rawValue)
                                .tag(choice)
                        }
                    }
                    .labelsHidden()
                }

                // Chooses where the badge sits within the inset bounds. This is the alignment
                // passed to contentMargins(for:edges:alignment:), and only affects views that
                // do not fill the size they are proposed.
                LabeledContent("Alignment") {
                    Picker("Alignment", selection: $alignmentChoice) {
                        ForEach(AlignmentChoice.allCases) { choice in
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
    if #available(iOS 27.1, *) {
        ContentMarginGuideExample()
    }
}
