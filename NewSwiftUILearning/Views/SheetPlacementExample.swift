//
//  SheetPlacementExample.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/24/26.
//

import SwiftUI

/// Shows how to choose where a sheet appears with the `presentationPlacement` modifier.
///
/// By default a sheet uses automatic placement, which lets the system decide. `presentationPlacement(_:)` is
/// applied to the content of the sheet and can instead place the sheet on the leading or trailing edge of the
/// presenting view, or center it. Only sheets respect the placement, and it is most useful with
/// `presentationDetents` so the content behind the sheet stays visible.
@available(iOS 27, *)
struct SheetPlacementExample: View {
    /// The places a sheet can be shown, mirroring the values of `PresentationPlacement`.
    enum Placement: String, CaseIterable {
        /// The system determines the placement.
        case automatic = "Automatic"

        /// The sheet is centered in the presenting view.
        case center = "Center"

        /// The sheet is placed on the leading edge of the presenting view.
        case leading = "Leading"

        /// The sheet is placed on the trailing edge of the presenting view.
        case trailing = "Trailing"

        /// The `PresentationPlacement` matching this choice.
        var presentationPlacement: PresentationPlacement {
            switch self {
            case .automatic:
                .automatic
            case .center:
                .center
            case .leading:
                .leading
            case .trailing:
                .trailing
            }
        }
    }

    /// The placement applied to the sheet.
    @State private var placement = Placement.automatic

    /// Whether the sheet is showing.
    @State private var showingSheet = false

    var body: some View {
        VStack(spacing: 24) {
            // The picker chooses which PresentationPlacement is applied to the next sheet that is shown.
            Picker("Placement", selection: $placement) {
                ForEach(Placement.allCases, id: \.self) { placement in
                    Text(placement.rawValue)
                }
            }
            .pickerStyle(.segmented)

            Button("Show Sheet") {
                showingSheet = true
            }
            .buttonStyle(.glassProminent)
        }
        .padding()
        .sheet(isPresented: $showingSheet) {
            VStack(spacing: 16) {
                Text("Placement: \(placement.rawValue)")
                    .font(.headline)

                Button("Dismiss") {
                    showingSheet = false
                }
                .buttonStyle(.glassProminent)
            }
//            .padding()
            .presentationPlacement(placement.presentationPlacement)
            .presentationCompactAdaptation(.sheet)
            .presentationDetents([.fraction(0.50), .medium, .large])
            .presentationCornerRadius(12)
        }
    }
}

@available(iOS 27, *)
#Preview {
    SheetPlacementExample()
}
