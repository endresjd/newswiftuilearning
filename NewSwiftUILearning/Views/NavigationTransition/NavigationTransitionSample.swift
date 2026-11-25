//
//  NavigationTransitionSample.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 11/25/26.
//

import SwiftUI

/// Shows every built-in style that can be passed to `navigationTransition(_:)`.
///
/// The modifier is applied to the destination view, outside of any container such as a `VStack`.
/// 1. `.automatic` - Lets the system choose the transition for the context.  Pushed in a `NavigationStack`.
/// 2. `.zoom(sourceID:in:)` - Zooms the destination from a source marked with `matchedTransitionSource(id:in:)`.
/// 3. `.crossFade` - Fades a sheet in over the content instead of sliding it up.
/// 4. `AnyNavigationTransition` - Type-erases a transition so that it can be chosen dynamically.
///
/// - Remark: The destination in each case is `NavigationTransitionDetail`.
/// - Experiment: Toggle the dynamic switch and present the sheet again to compare transitions.
/// - Requires: iOS 27 (`.automatic` and `.zoom` alone require iOS 18)
@available(iOS 27, *)
struct NavigationTransitionSample: View {
    /// The namespace shared by the zoom source and its destination.
    @Namespace private var namespace

    /// Whether the cross fade sheet is presented.
    @State private var showingCrossFade = false

    /// Whether the dynamic sheet is presented.
    @State private var showingDynamic = false

    /// Whether the dynamic sheet should use the cross fade transition.
    @State private var crossFading = true

    /// The transition the dynamic sheet uses, chosen from the toggle.
    var dynamicTransition: AnyNavigationTransition {
        crossFading ? AnyNavigationTransition(.crossFade) : AnyNavigationTransition(.automatic)
    }

    var body: some View {
        List {
            Section("Push") {
                NavigationLink("Automatic") {
                    NavigationTransitionDetail(title: "Automatic", color: .blue)
                        .navigationTransition(.automatic)
                }

                NavigationLink("Zoom") {
                    NavigationTransitionDetail(title: "Zoom", color: .green)
                        .navigationTransition(.zoom(sourceID: "zoom", in: namespace))
                }
                .matchedTransitionSource(id: "zoom", in: namespace)
            }

            Section("Sheet") {
                Button("Cross Fade") {
                    showingCrossFade = true
                }
            }

            Section("Dynamic") {
                Toggle("Cross fade", isOn: $crossFading)

                Button("Present Sheet") {
                    showingDynamic = true
                }
            }
        }
        .navigationTitle("Navigation Transition")
        .sheet(isPresented: $showingCrossFade) {
            NavigationTransitionDetail(title: "Cross Fade", color: .orange)
                .presentationDetents([.medium])
                .navigationTransition(.crossFade)
        }
        .sheet(isPresented: $showingDynamic) {
            NavigationTransitionDetail(title: "Dynamic", color: .purple)
                .presentationDetents([.medium])
                .navigationTransition(dynamicTransition)
        }
    }
}

@available(iOS 27, *)
#Preview {
    NavigationStack {
        NavigationTransitionSample()
    }
}
