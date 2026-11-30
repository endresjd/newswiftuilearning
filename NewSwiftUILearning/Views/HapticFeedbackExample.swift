//
//  HapticFeedbackExample.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/30/26.
//

import SwiftUI

/// Shows how to play haptic feedback with the `sensoryFeedback` modifier.
///
/// Covers fixed feedback played when a trigger value changes, impact feedback with a custom
/// weight and intensity, feedback that only plays when a condition is met, and feedback chosen
/// by a closure based on the old and new trigger values. Haptics only play on a physical device.
///
/// - SeeAlso: [Enabling Haptic Feedback with sensoryFeedback in SwiftUI](https://serialcoder.dev/swiftui/enabling-haptic-feedback-with-sensoryfeedback-in-swiftui)
struct HapticFeedbackExample: View {
    /// The phases used to choose feedback with a closure.
    enum Phase: String, CaseIterable {
        /// Nothing has started.
        case idle

        /// Work is in progress.
        case running

        /// Work finished successfully.
        case finished

        /// Work failed.
        case failed
    }

    /// Incremented each time the success button is tapped to trigger the feedback.
    @State private var successCount = 0

    /// Incremented each time the warning button is tapped to trigger the feedback.
    @State private var warningCount = 0

    /// Incremented each time the error button is tapped to trigger the feedback.
    @State private var errorCount = 0

    /// The selected color, which triggers selection feedback when it changes.
    @State private var color = "Red"

    /// The intensity, from 0 to 1, of the impact feedback.
    @State private var intensity = 0.5

    /// Incremented each time the impact button is tapped to trigger the feedback.
    @State private var impactCount = 0

    /// The stepper value, which only plays feedback when it increases.
    @State private var value = 0

    /// The current phase, which determines the feedback that plays when it changes.
    @State private var phase = Phase.idle

    var body: some View {
        Form {
            Section("Fixed feedback") {
                Button("Success") {
                    successCount += 1
                }
                .sensoryFeedback(.success, trigger: successCount)

                Button("Warning") {
                    warningCount += 1
                }
                .sensoryFeedback(.warning, trigger: warningCount)

                Button("Error") {
                    errorCount += 1
                }
                .sensoryFeedback(.error, trigger: errorCount)
            }

            Section("Selection") {
                // Selection feedback plays whenever the picked value changes.
                Picker("Color", selection: $color) {
                    Text("Red")
                        .tag("Red")

                    Text("Green")
                        .tag("Green")

                    Text("Blue")
                        .tag("Blue")
                }
                .pickerStyle(.segmented)
                .sensoryFeedback(.selection, trigger: color)
            }

            Section("Impact") {
                Slider(value: $intensity, in: 0...1)

                // The weight and intensity customize how strongly the impact is felt.
                Button("Heavy impact") {
                    impactCount += 1
                }
                .sensoryFeedback(.impact(weight: .heavy, intensity: intensity), trigger: impactCount)
            }

            Section("Conditional") {
                // The condition closure receives the old and new trigger values, so the
                // feedback only plays when the value goes up.
                Stepper("Value: \(value)", value: $value)
                    .sensoryFeedback(.increase, trigger: value) { oldValue, newValue in
                        newValue > oldValue
                    }
            }

            Section("Feedback from a closure") {
                Picker("Phase", selection: $phase) {
                    ForEach(Phase.allCases, id: \.self) { phase in
                        Text(phase.rawValue.capitalized)
                            .tag(phase)
                    }
                }
                // Returning nil plays no feedback for that transition.
                .sensoryFeedback(trigger: phase) { oldPhase, newPhase in
                    switch (oldPhase, newPhase) {
                    case (_, .finished):
                        return .success
                    case (_, .failed):
                        return .error
                    case (.idle, .running):
                        return .start
                    default:
                        return nil
                    }
                }
            }
        }
    }
}

#Preview {
    HapticFeedbackExample()
}
