//
//  ViewGroupingExample.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/18/26.
//

import SwiftUI

/// Looking into Geometry, compositing and drawing groups in SwiftUI.
///
/// This looks at geometryGroup, compositingGroup, and drawingGroup
///
/// Requriements:
///     - geometryGroup(): iOS 17, macOS 14
///     - compositingGroup(), drawingGroup(): iOS 13, macOS 10.15
/// - SeeAlso: [Geometry, compositing and drawing groups in SwiftUI](https://nilcoalescing.com/blog/GeometryCompositingAndDrawingGroupsInSwiftUI/)
@available(iOS 17.0, *)
struct ViewGroupingExample: View {
    @State private var isDelivered = false

    var body: some View {
        // When a container moves or changes size, we usually expect its
        // contents to animate with it as one unit. SwiftUI can instead pass
        // the geometry change through the container and apply the animation
        // to the individual leaf views that draw its contents. In most cases
        // the result looks the same, but the difference can become visible
        // when the container's contents also change during the animation.
        //
        // geometryGroup lets the animations happen for a view as whole so they
        // stay in sync.
        VStack {
            DeliveryStatusLabel(isDelivered: isDelivered)
                .geometryGroup()
                .frame(
                    maxWidth: .infinity,
                    alignment: isDelivered ? .trailing : .leading
                )

            Button("Update status") {
                withAnimation(.easeInOut(duration: 2.2)) {
                    isDelivered.toggle()
                }
            }
            .padding(.bottom)

            // Consider a row of overlapping collaborator avatars that becomes translucent
            // when sharing is paused. The opacity modifier is attached to the HStack, but
            // without an explicit compositing boundary, SwiftUI applies the opacity to each
            // avatar before combining them. The avatars underneath become visible through
            // the ones above them, changing the appearance of the overlapping areas.
            //
            // A compositing group makes compositing effects in this view’s ancestor views,
            // such as opacity and the blend mode, take effect before this view is rendered.

            CollaboratorAvatars(isPaused: true)
            CollaboratorAvatars(isPaused: false)

            // Composites this view’s contents into an offscreen image before final display.
            // This rasterizes the view into an image using an offscreen buffer.
            //
            // The drawingGroup() modifier in SwiftUI is primarily used to improve rendering
            // performance for complex graphics. It tells SwiftUI to composite the view’s
            // contents into a single offscreen image (powered by Metal) before displaying
            // it on screen.
            //
            // You should consider using it when:
            //     You are rendering a large number of graphical elements, such as complex
            //     charts, shapes, or animations.
            //
            //     You are experiencing frame rate drops due to expensive drawing operations.
            //
            //     You want to apply a visual effect (like a blur or opacity) to a complex
            //     hierarchy as a single, flattened layer.
            //
            // However, it should be used sparingly. Because it creates an offscreen image,
            // it can actually slow down performance for simple views or standard UI controls
            // (like text fields and lists), which are not fully supported.
            PhotoPreview()
                .drawingGroup()
                .padding(.top)
        }
        .padding()
    }
}

private struct DeliveryStatusLabel: View {
    let isDelivered: Bool

    private var color: Color {
        isDelivered ? .green : .blue
    }

    var body: some View {
        Text(isDelivered ? "Delivered" : "Out for delivery")
            .foregroundStyle(color)
            .padding()
            .background(color.opacity(0.15), in: .capsule)
    }
}

private struct CollaboratorAvatars: View {
    let isPaused: Bool

    var body: some View {
        HStack(spacing: -16) {
            Avatar(initials: "LM", color: .indigo)
            Avatar(initials: "AK", color: .pink)
            Avatar(initials: "SR", color: .teal)
        }
        .compositingGroup()
        .opacity(isPaused ? 0.3 : 1)
    }
}

private struct Avatar: View {
    let initials: String
    let color: Color

    var body: some View {
        Text(initials)
            .font(.title.bold())
            .foregroundStyle(.white)
            .padding()
            .background(color, in: .circle)
    }
}

private struct PhotoPreview: View {
    var body: some View {
        Color.clear
            .overlay {
                Image("dog")
                    .resizable()
                    .scaledToFill()
                    .blur(radius: 16)
            }
            .overlay {
                Image("dog")
                    .resizable()
                    .scaledToFit()
                    .clipShape(.rect(cornerRadius: 8))
                    .padding()
            }
            .aspectRatio(1, contentMode: .fit)
            .clipShape(.rect(cornerRadius: 20))
    }
}

#Preview {
    ViewGroupingExample()
}
