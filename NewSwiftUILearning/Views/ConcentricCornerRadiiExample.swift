//
//  ConcentricCornerRadiiExample.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 11/25/26.
//

import SwiftUI

/// Shows how to read concentric corner radii from a `GeometryProxy`.
///
/// That may sound like a small geometry improvement, but it solves a surprisingly common problem:
/// how do you make a custom-drawn view visually align with the rounded corners of the container
/// around it?
/// `ConcentricRectangle` draws concentric corners for you.  `GeometryProxy.concentricCornerRadii`
/// instead returns the radii as a `RectangleCornerRadii` so they can be used with any API that takes
/// corner radii, such as `UnevenRoundedRectangle(cornerRadii:)`.
/// 1. `concentricCornerRadii` - The radii that make the proxy's frame concentric with the container shape.
/// 2. `concentricCornerRadii(in:)` - The same calculation for an arbitrary frame, such as a view
///    inset further inside the proxy.
///
/// Both return `nil` when there is no container shape, so the radii fall back to square corners.
/// The container shape is set with `containerShape(_:)`.
///
/// - Remark: The sliders change the container's radius and how far each layer is inset.
/// - Experiment: Raise the inner inset until the inner radii reach zero and the corners become square.
/// - Requires: iOS 27
@available(iOS 27, *)
struct ConcentricCornerRadiiExample: View {
    /// The corner radius of the container shape.
    @State private var containerRadius = 60.0

    /// The padding between the container and the outer layer.
    @State private var inset = 12.0

    /// The padding between the outer layer and the inner layer.
    @State private var innerInset = 24.0

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                GeometryReader { proxy in
                    let radii = proxy.concentricCornerRadii ?? RectangleCornerRadii()

                    let innerFrame = CGRect(
                        x: innerInset,
                        y: innerInset,
                        width: max(proxy.size.width - innerInset * 2, 0),
                        height: max(proxy.size.height - innerInset * 2, 0)
                    )

                    let innerRadii = proxy.concentricCornerRadii(in: innerFrame) ?? RectangleCornerRadii()

                    ZStack {
                        UnevenRoundedRectangle(cornerRadii: radii)
                            .fill(.blue)

                        UnevenRoundedRectangle(cornerRadii: innerRadii)
                            .fill(.orange)
                            .padding(innerInset)

                        VStack {
                            Text("Outer top leading: \(Int(radii.topLeading)) pt")

                            Text("Inner top leading: \(Int(innerRadii.topLeading)) pt")
                        }
                        .bold()
                    }
                }
                .frame(height: 240)
                .padding(inset)
                .containerShape(RoundedRectangle(cornerRadius: containerRadius))
                .background(.gray.opacity(0.3), in: RoundedRectangle(cornerRadius: containerRadius))

                LabeledContent("Container radius: \(Int(containerRadius)) pt") {
                    Slider(value: $containerRadius, in: 0...100)
                }

                LabeledContent("Inset: \(Int(inset)) pt") {
                    Slider(value: $inset, in: 0...40)
                }

                LabeledContent("Inner inset: \(Int(innerInset)) pt") {
                    Slider(value: $innerInset, in: 0...80)
                }
            }
            .padding()
        }
    }
}

@available(iOS 27, *)
#Preview {
    ConcentricCornerRadiiExample()
}
