//
//  ArrangementViewSample.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 11/25/26.
//

import SwiftUI

/// Shows how to use `ArrangementView` to lay out a primary and a secondary view adaptively.
///
/// `ArrangementView` arranges its two pieces of content based on the environment.  The
/// `arrangementViewStyle(_:)` modifier selects how:
/// 1. `.automatic` - The default.  Resolves to the split style.
/// 2. `.split` - Places the primary and secondary views side by side along one or more axes.
/// 3. `.overlay` - Layers the primary view over the secondary view in z-order.
///
/// - Remark: `splitArrangementLayoutRatio(_:)` customizes how much space a view receives in a split.
/// - Experiment: Resize the window or rotate the device to watch the arrangement adapt.
/// - Requires: iOS 27.1
/// - SeeAlso: [SwiftUI ArrangementView for iPhone Duo Layouts](https://bitrig.com/blog/swiftui-arrangementview)
@available(iOS 27.1, *)
struct ArrangementViewSample: View {
    /// The arrangement styles that can be demonstrated.
    enum StyleChoice: String, CaseIterable, Identifiable {
        /// The default style, which resolves to split.
        case automatic = "Automatic"

        /// Primary and secondary views side by side.
        case split = "Split"

        /// Primary view layered over the secondary view.
        case overlay = "Overlay"

        /// The identifier used by `ForEach` and `Picker`.
        var id: String {
            rawValue
        }
    }

    /// The style currently applied to the arrangement view.
    @State private var styleChoice = StyleChoice.automatic

    var body: some View {
        VStack {
            Picker("Style", selection: $styleChoice) {
                ForEach(StyleChoice.allCases) { choice in
                    Text(choice.rawValue)
                        .tag(choice)
                }
            }
            .pickerStyle(.segmented)
            .padding()

            switch styleChoice {
            case .automatic:
                ArrangementView {
                    Text("Primary")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(.blue.opacity(0.3))
                        .splitArrangementLayoutRatio(0.6)
                } secondary: {
                    Text("Secondary")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(.green.opacity(0.3))
                }
                .arrangementViewStyle(.automatic)
            case .split:
                ArrangementView {
                    Text("Primary")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(.blue.opacity(0.3))
                        .splitArrangementLayoutRatio(0.6)
                } secondary: {
                    Text("Secondary")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(.green.opacity(0.3))
                }
                .arrangementViewStyle(.split)
            case .overlay:
                ArrangementView {
                    Text("Primary")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(.blue.opacity(0.3))
                } secondary: {
                    Text("Secondary")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(.green.opacity(0.3))
                }
                .arrangementViewStyle(.overlay)
            }
        }
        .font(.title)
    }
}

@available(iOS 27.1, *)
#Preview {
    ArrangementViewSample()
}

@available(iOS 27.1, *)
#Preview(traits: .landscapeLeft) {
    ArrangementViewSample()
}
