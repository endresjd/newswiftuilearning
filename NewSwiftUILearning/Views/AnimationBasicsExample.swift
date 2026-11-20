//
//  AnimationBasicsExample.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/18/26.
//

import SwiftUI

/// Shows basic animation code.
///
/// iOS 17 is the minimum for AnimationBasics.
///
/// The limiting API is the withAnimation(_:_:completion:) overload at AnimationBasics.swift:52-56. Its completion: closure was
/// added in iOS 17, as the comment at line 45 also says.
///
/// The other APIs in the view are older:
///
///     • .animation(_:value:) needs iOS 15.
///     • .foregroundStyle needs iOS 15.
///     • @State, ScrollView and Button need iOS 13 or 14.
///
/// If you don't need the completion callback, you could drop completion: and lower the minimum to iOS 15.
///
/// - SeeAlso: [Understanding basic animations in SwiftUI](https://tanaschita.com/swiftui-basic-animations/)
struct AnimationBasicsExample: View {
    @State private var color = Color.brown
    @State private var color2 = Color.green
    @State private var status = "Change Color"

    var body: some View {
        // These animations don't seem to work when in a List or Form.  Using .transition helps
        // some.
        ScrollView {
            // The modifier does not animate the value itself. The value parameter
            // defines which state change should trigger the animation. Whenever the
            // value of color changes, SwiftUI animates all affected updates.
            //
            // This type of animation is often referred to as an implicit animation
            // because the view automatically animates when the specified state
            // changes.
            //
            // To disable: .animation(nil, value: color)
            //
            // animation(_:value:) works well when a specific view should always
            // animate in response to a particular state change
            Button("Change color") {
                color = color == .brown ? .mint : .brown
            }
            .padding(20)
            .background(color)
            .foregroundStyle(.white)
            .animation(.easeInOut, value: color)

            // Instead of attaching the animation to a view, we can also explicitly
            // animate state changes by using the withAnimation global function
            // In this approach, the animation is applied to all view updates caused by
            // the state changes inside the withAnimation closure
            //
            // This shows the use of the optional completion function that gets
            // called when the animation is finished.  iOS 17+.
            Button(status) {
                status = "Animating"

                // withAnimation is often the better choice when multiple state
                // changes should animate together or when we want more explicit
                // control over when animations occur.
                withAnimation(.easeInOut) {
                    color2 = color2 == .green ? .yellow : .green
                } completion: {
                    status = "Change Color"
                }
            }
            .padding(20)
            .background(color2)
            .foregroundStyle(.white)
        }
    }
}

#Preview {
    AnimationBasicsExample()
}
