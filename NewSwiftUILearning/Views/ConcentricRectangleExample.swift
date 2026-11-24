//
//  ConcentricRectangleExample.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/24/26.
//

import SwiftUI

/// Shows how to use iOS 26's ConcentricRectangle.
///
/// `ConcentricRectangle` is a shape whose corner radii are calculated from the container shape it is placed in
/// (set with `containerShape`) and from how far it is inset from that container. Each corner shares a center
/// point with the matching corner of the container, so nested layers always look evenly spaced, no matter how
/// the container radius or the insets change.
///
/// The view shows three stacks of four nested layers. All three use the same inset, and the second and third
/// use the same container shape, so the only difference between them is how each layer's corners are drawn.
///
/// - Fixed radius: Each layer is a `RoundedRectangle` with the same corner radius. Because the layers are
///   inset from one another but the radius never changes, the corners are not concentric and the gap between
///   layers looks wider at the corners than along the edges. This is the baseline that shows the problem
///   `ConcentricRectangle` solves.
/// - Concentric: Each layer is a `ConcentricRectangle`. Its corner radius is the container's radius minus the
///   distance from the container's edge, so every corner shares a center with the corner around it and the gap
///   stays even all the way around. A corner that would shrink to zero becomes square, unless the minimum
///   radius option (`concentric(minimum:)`) is turned on to keep a floor on the radius.
/// - ContainerRelativeShape: Each layer is a `ContainerRelativeShape`, which is replaced by the container
///   shape inset to fit its frame. It follows the container's curve, which is the pre-iOS 26 way to nest
///   shapes, but it does not offer per-corner styles such as a minimum radius.
///
/// The sliders adjust the container radius and the inset for the concentric stacks, and the toggle applies
/// a minimum radius to the `ConcentricRectangle` stack only. The fixed radius stack uses the container radius
/// slider for its fixed radius, so the three stacks always start from the same corner size.
@available(iOS 26, *)
struct ConcentricRectangleExample: View {
    /// The corner radius of the container shape that the concentric rectangles are nested in.
    @State private var containerRadius = 60.0

    /// The padding between each nested layer.
    @State private var inset = 12.0

    /// Whether a minimum corner radius is applied to the concentric corners.
    @State private var minimumEnabled = false

    /// The minimum corner radius used when `minimumEnabled` is on.
    @State private var minimumRadius = 12.0

    /// The corner style applied to every concentric rectangle.
    ///
    /// With a minimum, a corner that would become square (or tighter than the minimum) keeps the minimum radius.
    private var corners: Edge.Corner.Style {
        minimumEnabled ? .concentric(minimum: .fixed(minimumRadius)) : .concentric
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                Text("Fixed radius")
                    .font(.headline)

                Text("RoundedRectangle")
                    .bold()
                    .padding(22)
                    .background(.red, in: RoundedRectangle(cornerRadius: containerRadius))
                    .padding(inset)
                    .background(.orange, in: RoundedRectangle(cornerRadius: containerRadius))
                    .padding(inset)
                    .background(.yellow, in: RoundedRectangle(cornerRadius: containerRadius))
                    .padding(inset)
                    .background(.green, in: RoundedRectangle(cornerRadius: containerRadius))

                Text("Concentric")
                    .font(.headline)

                // Each background resolves its corner radii from the container shape below and from its own
                // distance to the container's edge, so every layer is concentric with the one around it.
                Text("ConcentricRectangle")
                    .bold()
                    .padding(22)
                    .background(ConcentricRectangle(corners: corners, isUniform: true).fill(.red))
                    .padding(inset)
                    .background(ConcentricRectangle(corners: corners, isUniform: true).fill(.orange))
                    .padding(inset)
                    .background(ConcentricRectangle(corners: corners, isUniform: true).fill(.yellow))
                    .padding(inset)
                    .background(ConcentricRectangle(corners: corners, isUniform: true).fill(.green))
                    .containerShape(RoundedRectangle(cornerRadius: containerRadius))

                Text("ContainerRelativeShape")
                    .font(.headline)

                // ContainerRelativeShape takes the container shape below and insets it by the padding
                // between layers, so it follows the container's curve but does not calculate a new
                // radius for each corner the way ConcentricRectangle does.
                Text("ContainerRelativeShape")
                    .bold()
                    .padding(22)
                    .background(ContainerRelativeShape().fill(.red))
                    .padding(inset)
                    .background(ContainerRelativeShape().fill(.orange))
                    .padding(inset)
                    .background(ContainerRelativeShape().fill(.yellow))
                    .padding(inset)
                    .background(ContainerRelativeShape().fill(.green))
                    .containerShape(RoundedRectangle(cornerRadius: containerRadius))

                Divider()

                // The container radius is the radius of the shape passed to containerShape. Dragging it
                // changes every concentric corner at once.
                LabeledContent("Container radius: \(Int(containerRadius)) pt") {
                    Slider(value: $containerRadius, in: 0...100)
                }

                // The inset is the padding between layers. Concentric radii shrink by exactly this distance
                // from one layer to the next.
                LabeledContent("Inset: \(Int(inset)) pt") {
                    Slider(value: $inset, in: 0...40)
                }

                // Turns on concentric(minimum:) so inner corners never become tighter than the minimum radius.
                Toggle("Minimum radius", isOn: $minimumEnabled)

                if minimumEnabled {
                    LabeledContent("Minimum: \(Int(minimumRadius)) pt") {
                        Slider(value: $minimumRadius, in: 0...40)
                    }
                }
            }
            .padding()
        }
    }
}

@available(iOS 26, *)
#Preview {
    ConcentricRectangleExample()
}
