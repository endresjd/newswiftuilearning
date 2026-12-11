//
//  DeviceHingeExample.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import SwiftUI

/// Shows how to read the state of a foldable device's hinge with `DeviceHinge`.
///
/// The `onHingeChange(isEnabled:_:)` modifier reports a `DeviceHingeContext` whenever the hinge moves.
/// The context's optional `hinge` property is a `DeviceHinge` which provides:
/// 1. `angle` - The current angle of the hinge as an `Angle`.
/// 2. `status` - The system determined `DeviceHinge.Status`: `.closed`, `.partiallyOpen`, or `.fullyOpen`.
///
/// - Remark: `hinge` is `nil` on devices without a hinge, so always provide a fallback.
/// - Experiment: Run on a foldable device and open and close it to watch the values update.
/// - Requires: iOS 27.1
@available(iOS 27.1, *)
struct DeviceHingeExample: View {
    /// The most recently reported hinge, or `nil` when the device has no hinge.
    @State private var hinge: DeviceHinge?

    /// Whether hinge changes are currently being observed.
    @State private var observing = true

    /// The number of hinge changes received since the view appeared.
    @State private var changeCount = 0

    var body: some View {
        VStack(spacing: 20) {
            Toggle("Observe Hinge Changes", isOn: $observing)
                .padding(.horizontal)

            if let hinge {
                Text("\(hinge.angle.degrees, format: .number.precision(.fractionLength(1)))°")
                    .font(.system(size: 60, weight: .bold, design: .rounded))
                    .monospacedDigit()

                Text(statusText(for: hinge.status))
                    .font(.title2)

                Gauge(value: min(max(hinge.angle.degrees, 0), 180), in: 0...180) {
                    Text("Angle")
                }
                .padding(.horizontal)
            } else {
                ContentUnavailableView(
                    "Hinge Unavailable",
                    systemImage: "rectangle.split.2x1",
                    description: Text("This device does not report hinge information.")
                )
            }

            Text("Changes received: \(changeCount)")
                .foregroundStyle(.secondary)
        }
        .onHingeChange(isEnabled: observing) { _, newContext in
            hinge = newContext.hinge
            changeCount += 1
        }
    }

    /// Converts a hinge status into text suitable for display.
    ///
    /// - Parameter status: The status reported by the hinge.
    /// - Returns: A human readable description of the status.
    private func statusText(for status: DeviceHinge.Status) -> String {
        if status == .closed {
            return "Closed"
        }

        if status == .partiallyOpen {
            return "Partially Open"
        }

        if status == .fullyOpen {
            return "Fully Open"
        }

        return "Unknown"
    }
}

@available(iOS 27.1, *)
#Preview {
    DeviceHingeExample()
}
